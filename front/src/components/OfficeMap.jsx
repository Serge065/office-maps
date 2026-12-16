import { useRef, useState, useEffect, useCallback, useMemo, forwardRef, useImperativeHandle } from 'react';
import './OfficeMap.css';
import { useTheme } from '../context/ThemeContext';
import { decodeSvgDataUrl, encodeSvgDataUrl, replaceBlackColor } from '../utils/svg';

const MIN_ZOOM = 0.2;
const MAX_ZOOM = 3;
const ZOOM_STEP = 0.12;
const BG_STORAGE_KEY = 'office_map_bg';
const MIN_DESK_SIZE = 40;
const MIN_LABEL_SIZE = 40;

const OfficeMap = forwardRef(function OfficeMap({
    desks,
    labels = [],
    printers = [],
    selectedDeskId,
    onDeskClick,
    editMode = false,

    onMapClick,
    onDeleteDesk,
    onBgChange,
    bgImageExternal,

    onLabelMove,
    onLabelMoveDone,
    onLabelRotate,
    onLabelRotateDone,
    onLabelResize,
    onLabelResizeDone,
    onLabelDelete,
    onLabelTextChange,

    onDeskMove,
    onDeskMoveDone,
    onDeskRotate,
    onDeskRotateDone,
    onDeskResize,
    onDeskResizeDone,

    onPrinterMove,
    onPrinterMoveDone,
    onPrinterClick,
    onPrinterDoubleClick,
    onPrinterDelete,
    onPrinterEdit,
    showPrinterEditMode = false,
}, ref) {
    const containerRef = useRef(null);
    const [pan, setPan] = useState({ x: 0, y: 0 });
    const [zoom, setZoom] = useState(1);
    const [isPanning, setIsPanning] = useState(false);
    const [panStart, setPanStart] = useState(null);

    // ── Desk interaction state ───────────────────────────────────────
    const [activeDeskId, setActiveDeskId] = useState(null);
    const activeDeskIdRef = useRef(null);
    useEffect(() => { activeDeskIdRef.current = activeDeskId; }, [activeDeskId]);

    const [draggingDesk, setDraggingDesk] = useState(null);
    const [dragOffset, setDragOffset] = useState({ x: 0, y: 0 });
    const wasDraggingRef = useRef(false);
    const dragMovedRef = useRef(false);

    const [rotatingDesk, setRotatingDesk] = useState(null);
    const [resizingDesk, setResizingDesk] = useState(null);

    // ── Label interaction state ──────────────────────────────────────
    const [activeLabelId, setActiveLabelId] = useState(null);
    const activeLabelIdRef = useRef(null);
    useEffect(() => { activeLabelIdRef.current = activeLabelId; }, [activeLabelId]);

    const [draggingLabel, setDraggingLabel] = useState(null);
    const [labelDragOffset, setLabelDragOffset] = useState({ x: 0, y: 0 });
    const labelDragMovedRef = useRef(false);
    const labelWasDraggingRef = useRef(false);

    const [rotatingLabel, setRotatingLabel] = useState(null);
    const [resizingLabel, setResizingLabel] = useState(null);

    // ── Printer interaction state ────────────────────────────────────
    const [activePrinterId, setActivePrinterId] = useState(null);
    const activePrinterIdRef = useRef(null);
    useEffect(() => { activePrinterIdRef.current = activePrinterId; }, [activePrinterId]);

    const [draggingPrinter, setDraggingPrinter] = useState(null);
    const [printerDragOffset, setPrinterDragOffset] = useState({ x: 0, y: 0 });
    const printerDragMovedRef = useRef(false);
    const printerWasDraggingRef = useRef(false);

    // inline text editing
    const [editingLabelId, setEditingLabelId] = useState(null);
    const [editingLabelText, setEditingLabelText] = useState('');
    const labelInputRef = useRef(null);

    const [highlightId, setHighlightId] = useState(null);

    const [bgImage, setBgImage] = useState(null);
    const bgFileRef = useRef(null);

    const { theme } = useTheme();

    const displayBg = useMemo(() => {
        if (!bgImage) return null;
        if (theme !== 'dark') return bgImage;

        const svg = decodeSvgDataUrl(bgImage);
        if (!svg) return bgImage;

        return encodeSvgDataUrl(replaceBlackColor(svg));
    }, [bgImage, theme]);

    const panRef = useRef(pan);
    const zoomRef = useRef(zoom);
    useEffect(() => { panRef.current = pan; }, [pan]);
    useEffect(() => { zoomRef.current = zoom; }, [zoom]);

    useEffect(() => {
        if (bgImageExternal !== undefined) {
            setBgImage(bgImageExternal);
        } else {
            const saved = localStorage.getItem(BG_STORAGE_KEY);
            if (saved) setBgImage(saved);
        }
    }, [bgImageExternal]);

    useEffect(() => {
        if (containerRef.current) {
            const { width, height } = containerRef.current.getBoundingClientRect();
            const initialPan = { x: (width - 2400) / 2, y: (height - 1600) / 2 };
            setPan(initialPan);
            panRef.current = initialPan;
        }
    }, []);

    useEffect(() => {
        if (selectedDeskId) {
            setHighlightId(selectedDeskId);
            const timer = setTimeout(() => setHighlightId(null), 2200);
            return () => clearTimeout(timer);
        }
    }, [selectedDeskId]);

    // focus input when entering edit mode
    useEffect(() => {
        if (editingLabelId && labelInputRef.current) {
            labelInputRef.current.focus();
            labelInputRef.current.select();
        }
    }, [editingLabelId]);

    const handleBgUpload = useCallback((e) => {
        const file = e.target.files?.[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = (ev) => {
            const dataUrl = ev.target.result;
            setBgImage(dataUrl);
            try {
                localStorage.setItem(BG_STORAGE_KEY, dataUrl);
            } catch {
                // QuotaExceededError — файл слишком большой для localStorage, игнорируем
            }
            onBgChange?.(dataUrl);
        };
        reader.readAsDataURL(file);
        e.target.value = '';
    }, [onBgChange]);

    const handleBgRemove = useCallback(() => {
        setBgImage(null);
        localStorage.removeItem(BG_STORAGE_KEY);
        onBgChange?.(null);
    }, [onBgChange]);

    const handleWheel = useCallback((e) => {
        e.preventDefault();
        const delta = e.deltaY > 0 ? -ZOOM_STEP : ZOOM_STEP;
        const rect = containerRef.current.getBoundingClientRect();

        const mx = e.clientX - rect.left;
        const my = e.clientY - rect.top;

        const oldZ = zoomRef.current;
        const newZ = Math.min(MAX_ZOOM, Math.max(MIN_ZOOM, oldZ + delta));
        const scale = newZ / oldZ;
        const oldP = panRef.current;
        const newP = {
            x: mx - scale * (mx - oldP.x),
            y: my - scale * (my - oldP.y),
        };
        zoomRef.current = newZ;
        panRef.current = newP;
        setZoom(newZ);
        setPan(newP);
    }, []);

    useEffect(() => {
        const el = containerRef.current;
        if (!el) return;
        el.addEventListener('wheel', handleWheel, { passive: false });
        return () => el.removeEventListener('wheel', handleWheel);
    }, [handleWheel]);

    // ── Mouse move ───────────────────────────────────────────────────
    const handleMouseMove = useCallback((e) => {
        const rect = containerRef.current.getBoundingClientRect();
        const mouseX = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const mouseY = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;

        // printer drag
        if (draggingPrinter !== null) {
            printerDragMovedRef.current = true;
            const x = mouseX - printerDragOffset.x;
            const y = mouseY - printerDragOffset.y;
            onPrinterMove?.(draggingPrinter, Math.round(x), Math.round(y));
            return;
        }

        // desk rotate
        if (rotatingDesk) {
            const cx = rotatingDesk.x + rotatingDesk.width / 2;
            const cy = rotatingDesk.y + rotatingDesk.height / 2;
            const currentAngle = Math.atan2(mouseY - cy, mouseX - cx) * 180 / Math.PI;
            const delta = currentAngle - rotatingDesk.startAngle;
            let newRotation = rotatingDesk.startRotation + delta;
            if (e.shiftKey) newRotation = Math.round(newRotation / 45) * 45;
            onDeskRotate?.(rotatingDesk.id, newRotation);
            return;
        }

        // desk resize
        if (resizingDesk) {
            dragMovedRef.current = true;
            const dx = mouseX - resizingDesk.startMouseX;
            const dy = mouseY - resizingDesk.startMouseY;
            const r = -(resizingDesk.rotation ?? 0) * Math.PI / 180;
            const localDx = dx * Math.cos(r) - dy * Math.sin(r);
            const localDy = dx * Math.sin(r) + dy * Math.cos(r);
            const newW = Math.max(MIN_DESK_SIZE, resizingDesk.startW + localDx);
            const newH = Math.max(MIN_DESK_SIZE, resizingDesk.startH + localDy);
            onDeskResize?.(resizingDesk.id, Math.round(newW), Math.round(newH));
            return;
        }

        // desk drag
        if (draggingDesk !== null) {
            dragMovedRef.current = true;
            const x = mouseX - dragOffset.x;
            const y = mouseY - dragOffset.y;
            onDeskMove?.(draggingDesk, Math.round(x), Math.round(y));
            return;
        }

        // label rotate
        if (rotatingLabel) {
            const cx = rotatingLabel.x + rotatingLabel.width / 2;
            const cy = rotatingLabel.y + rotatingLabel.height / 2;
            const currentAngle = Math.atan2(mouseY - cy, mouseX - cx) * 180 / Math.PI;
            const delta = currentAngle - rotatingLabel.startAngle;
            let newRotation = rotatingLabel.startRotation + delta;
            if (e.shiftKey) newRotation = Math.round(newRotation / 45) * 45;
            onLabelRotate?.(rotatingLabel.id, newRotation);
            return;
        }

        // label resize
        if (resizingLabel) {
            labelDragMovedRef.current = true;
            const dx = mouseX - resizingLabel.startMouseX;
            const dy = mouseY - resizingLabel.startMouseY;
            const r = -(resizingLabel.rotation ?? 0) * Math.PI / 180;
            const localDx = dx * Math.cos(r) - dy * Math.sin(r);
            const localDy = dx * Math.sin(r) + dy * Math.cos(r);
            const newW = Math.max(MIN_LABEL_SIZE, resizingLabel.startW + localDx);
            const newH = Math.max(MIN_LABEL_SIZE, resizingLabel.startH + localDy);
            onLabelResize?.(resizingLabel.id, Math.round(newW), Math.round(newH));
            return;
        }

        // label drag
        if (draggingLabel !== null) {
            labelDragMovedRef.current = true;
            const x = mouseX - labelDragOffset.x;
            const y = mouseY - labelDragOffset.y;
            onLabelMove?.(draggingLabel, Math.round(x), Math.round(y));
            return;
        }

        if (!isPanning || !panStart) return;
        const np = { x: e.clientX - panStart.x, y: e.clientY - panStart.y };
        setPan(np);
        panRef.current = np;
    }, [
        isPanning, panStart,
        draggingDesk, dragOffset, rotatingDesk, resizingDesk,
        draggingLabel, labelDragOffset, rotatingLabel, resizingLabel,
        draggingPrinter, printerDragOffset,
        onDeskMove, onDeskRotate, onDeskResize,
        onLabelMove, onLabelRotate, onLabelResize,
        onPrinterMove
    ]);

    // ── Mouse up ─────────────────────────────────────────────────────
    const handleMouseUp = useCallback(() => {
        if (draggingPrinter !== null) {
            if (printerDragMovedRef.current) {
                printerWasDraggingRef.current = true;
                onPrinterMoveDone?.(draggingPrinter);
            }
            setDraggingPrinter(null);
            printerDragMovedRef.current = false;
            return;
        }
        if (rotatingDesk) { onDeskRotateDone?.(rotatingDesk.id); setRotatingDesk(null); }
        if (resizingDesk) {
            if (dragMovedRef.current) onDeskResizeDone?.(resizingDesk.id);
            setResizingDesk(null); dragMovedRef.current = false; return;
        }
        if (draggingDesk !== null) {
            if (dragMovedRef.current) { wasDraggingRef.current = true; onDeskMoveDone?.(draggingDesk); }
            setDraggingDesk(null); dragMovedRef.current = false; return;
        }
        if (rotatingLabel) { onLabelRotateDone?.(rotatingLabel.id); setRotatingLabel(null); return; }
        if (resizingLabel) {
            if (labelDragMovedRef.current) onLabelResizeDone?.(resizingLabel.id);
            setResizingLabel(null); labelDragMovedRef.current = false; return;
        }
        if (draggingLabel !== null) {
            if (labelDragMovedRef.current) { labelWasDraggingRef.current = true; onLabelMoveDone?.(draggingLabel); }
            setDraggingLabel(null); labelDragMovedRef.current = false; return;
        }
        setIsPanning(false); setPanStart(null);
    }, [
        draggingDesk, rotatingDesk, resizingDesk,
        draggingLabel, rotatingLabel, resizingLabel,
        draggingPrinter,
        onDeskMoveDone, onDeskRotateDone, onDeskResizeDone,
        onLabelMoveDone, onLabelRotateDone, onLabelResizeDone,
        onPrinterMoveDone
    ]);

    // ── Desk handlers ────────────────────────────────────────────────
    const handleDeskMouseDown = useCallback((e, desk) => {
        if (!editMode) return;
        if (e.target.closest('.desk-rotate-handle')) return;
        if (e.target.closest('.desk-resize-handle')) return;
        e.stopPropagation();
        //e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        dragMovedRef.current = false;
        wasDraggingRef.current = false;
        setDraggingDesk(desk.id);
        setDragOffset({ x: mx - desk.x, y: my - desk.y });
    }, [editMode]);

    const handleRotateMouseDown = useCallback((e, desk) => {
        e.stopPropagation(); e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        const cx = desk.x + desk.width / 2;
        const cy = desk.y + desk.height / 2;
        setRotatingDesk({
            id: desk.id, x: desk.x, y: desk.y, width: desk.width, height: desk.height,
            startAngle: Math.atan2(my - cy, mx - cx) * 180 / Math.PI,
            startRotation: desk.rotation ?? 0,
        });
    }, []);

    const handleResizeMouseDown = useCallback((e, desk) => {
        e.stopPropagation(); e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        dragMovedRef.current = false;
        setResizingDesk({ id: desk.id, startMouseX: mx, startMouseY: my, startW: desk.width, startH: desk.height, rotation: desk.rotation ?? 0 });
    }, []);

    const handleDeskDoubleClick = useCallback((e, desk) => {
        e.stopPropagation();
        onDeskClick?.(desk);
    }, [onDeskClick]);

    const handleDeskClick = useCallback((e, desk) => {
        e.stopPropagation();
        if (wasDraggingRef.current) { wasDraggingRef.current = false; return; }
        if (!editMode) return;
        setActiveDeskId(id => id === desk.id ? null : desk.id);
        setActiveLabelId(null);
    }, [editMode]);

    // ── Label handlers ───────────────────────────────────────────────
    const handleLabelMouseDown = useCallback((e, label) => {
        if (!editMode) return;
        if (e.target.closest('.label-rotate-handle')) return;
        if (e.target.closest('.label-resize-handle')) return;
        if (e.target.closest('.label-text-input')) return;
        e.stopPropagation(); e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        labelDragMovedRef.current = false;
        labelWasDraggingRef.current = false;
        setDraggingLabel(label.id);
        setLabelDragOffset({ x: mx - label.x, y: my - label.y });
    }, [editMode]);

    const handleLabelRotateMouseDown = useCallback((e, label) => {
        e.stopPropagation(); e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        const cx = label.x + label.width / 2;
        const cy = label.y + label.height / 2;
        setRotatingLabel({
            id: label.id, x: label.x, y: label.y, width: label.width, height: label.height,
            startAngle: Math.atan2(my - cy, mx - cx) * 180 / Math.PI,
            startRotation: label.rotation ?? 0,
        });
    }, []);

    const handleLabelResizeMouseDown = useCallback((e, label) => {
        e.stopPropagation(); e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        labelDragMovedRef.current = false;
        setResizingLabel({ id: label.id, startMouseX: mx, startMouseY: my, startW: label.width, startH: label.height, rotation: label.rotation ?? 0 });
    }, []);

    const handleLabelClick = useCallback((e, label) => {
        e.stopPropagation();
        if (labelWasDraggingRef.current) { labelWasDraggingRef.current = false; return; }
        if (!editMode) return;
        setActiveLabelId(id => id === label.id ? null : label.id);
        setActiveDeskId(null);
    }, [editMode]);

    const handleLabelDoubleClick = useCallback((e, label) => {
        if (!editMode) return;
        e.stopPropagation();
        setEditingLabelId(label.id);
        setEditingLabelText(label.text);
    }, [editMode]);

    const commitLabelText = useCallback(() => {
        if (editingLabelId) {
            onLabelTextChange?.(editingLabelId, editingLabelText || 'Надпись');
            setEditingLabelId(null);
        }
    }, [editingLabelId, editingLabelText, onLabelTextChange]);

    // ── Printer handlers ─────────────────────────────────────────────
    const handlePrinterMouseDown = useCallback((e, printer) => {
        if (!editMode) return;
        e.stopPropagation();
        e.preventDefault();
        const rect = containerRef.current.getBoundingClientRect();
        const mx = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const my = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        printerDragMovedRef.current = false;
        printerWasDraggingRef.current = false;
        setDraggingPrinter(printer.id);
        setPrinterDragOffset({ x: mx - printer.x, y: my - printer.y });
    }, [editMode]);

    const handlePrinterClick = useCallback((e, printer) => {
        e.stopPropagation();
        if (printerWasDraggingRef.current) { printerWasDraggingRef.current = false; return; }
        setActivePrinterId(id => id === printer.id ? null : printer.id);
        setActiveDeskId(null);
        setActiveLabelId(null);
        onPrinterClick?.(printer);
    }, [onPrinterClick]);

    const handlePrinterDoubleClick = useCallback((e, printer) => {
        e.stopPropagation();
        if (editMode) {
            onPrinterEdit?.(printer);
        } else {
            onPrinterDoubleClick?.(printer);
        }
    }, [editMode, onPrinterEdit, onPrinterDoubleClick]);

    // ── Map handlers ─────────────────────────────────────────────────
    const handleMapMouseDown = useCallback((e) => {
        if (e.button !== 0) return;
        if (e.target.closest('.printer-rect')) return;
        if (e.target.closest('.desk-rect')) return;
        if (e.target.closest('.desk-rotate-handle')) return;
        if (e.target.closest('.desk-resize-handle')) return;
        if (e.target.closest('.label-rect')) return;
        if (e.target.closest('.label-rotate-handle')) return;
        if (e.target.closest('.label-resize-handle')) return;
        setActiveDeskId(null);
        setActiveLabelId(null);
        setIsPanning(true);
        setPanStart({ x: e.clientX - panRef.current.x, y: e.clientY - panRef.current.y });
    }, []);

    const getVisibleCenter = useCallback(() => {
        if (!containerRef.current) return { x: 0, y: 0 };
        const { width, height } = containerRef.current.getBoundingClientRect();
        return {
            x: (width / 2 - panRef.current.x) / zoomRef.current,
            y: (height / 2 - panRef.current.y) / zoomRef.current,
        };
    }, []);

    const panToDesk = useCallback((cx, cy) => {
        if (!containerRef.current) return;
        const { width, height } = containerRef.current.getBoundingClientRect();
        const z = zoomRef.current;
        const newP = { x: width / 2 - cx * z, y: height / 2 - cy * z };
        panRef.current = newP;
        setPan(newP);
    }, []);

    useImperativeHandle(ref, () => ({ getVisibleCenter, panToDesk }), [getVisibleCenter, panToDesk]);

    // Delete key handler
    useEffect(() => {
        if (!editMode) return;
        const handler = (e) => {
            if (e.key !== 'Delete' && e.key !== 'Backspace') return;
            const tag = document.activeElement?.tagName;
            if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT') return;

            const deskId = activeDeskIdRef.current;
            if (deskId != null) { onDeleteDesk?.(deskId); setActiveDeskId(null); return; }

            const labelId = activeLabelIdRef.current;
            if (labelId != null) { onLabelDelete?.(labelId); setActiveLabelId(null); }

            const printerId = activePrinterIdRef.current;
            if (printerId != null) { onPrinterDelete?.(printerId); setActivePrinterId(null); }
        };
        window.addEventListener('keydown', handler);
        return () => window.removeEventListener('keydown', handler);
    }, [editMode, onDeleteDesk, onLabelDelete]);

    const handleMapDblClick = useCallback((e) => {
        if (!editMode) return;
        if (e.target.closest('.printer-rect')) return;
        if (e.target.closest('.desk-rect')) return;
        if (e.target.closest('.label-rect')) return;
        if (wasDraggingRef.current) { wasDraggingRef.current = false; return; }
        const rect = containerRef.current.getBoundingClientRect();
        const x = (e.clientX - rect.left - panRef.current.x) / zoomRef.current;
        const y = (e.clientY - rect.top - panRef.current.y) / zoomRef.current;
        onMapClick?.({ x: Math.round(x - 50), y: Math.round(y - 25) });
    }, [editMode, onMapClick]);

    const zoomToward = useCallback((delta) => {
        if (!containerRef.current) return;
        const { width, height } = containerRef.current.getBoundingClientRect();
        const mx = width / 2;
        const my = height / 2;
        const oldZ = zoomRef.current;
        const newZ = Math.min(MAX_ZOOM, Math.max(MIN_ZOOM, oldZ + delta));
        const scale = newZ / oldZ;
        const oldP = panRef.current;
        const newP = { x: mx - scale * (mx - oldP.x), y: my - scale * (my - oldP.y) };
        zoomRef.current = newZ; panRef.current = newP;
        setZoom(newZ); setPan(newP);
    }, []);

    const zoomIn = useCallback(() => zoomToward(ZOOM_STEP * 2), [zoomToward]);
    const zoomOut = useCallback(() => zoomToward(-ZOOM_STEP * 2), [zoomToward]);
    const resetView = () => {
        if (containerRef.current) {
            const { width, height } = containerRef.current.getBoundingClientRect();
            const np = { x: (width - 2400) / 2, y: (height - 1600) / 2 };
            setPan(np); panRef.current = np;
            setZoom(1); zoomRef.current = 1;
        }
    };

    const isInteracting = draggingDesk !== null || rotatingDesk !== null || resizingDesk !== null
        || draggingLabel !== null || rotatingLabel !== null || resizingLabel !== null
        || draggingPrinter !== null;

    return (
        <div
            className={[
                'map-container',
                isPanning ? 'map-panning' : '',
                editMode ? 'map-edit-mode' : '',
                isInteracting ? 'map-interacting' : '',
            ].filter(Boolean).join(' ')}
            ref={containerRef}
            onMouseDown={handleMapMouseDown}
            onMouseMove={handleMouseMove}
            onMouseUp={handleMouseUp}
            onMouseLeave={handleMouseUp}
            onDoubleClick={handleMapDblClick}
        >
            <div
                className="map-viewport"
                style={{ transform: `translate(${pan.x}px, ${pan.y}px) scale(${zoom})` }}
            >
                {/* Custom background image */}
                {displayBg && (
                    <img
                        src={displayBg}
                        className="floor-bg-image"
                        alt="floor plan"
                        draggable={false}
                    />
                )}

                {/* Desk elements */}
                {desks.map(desk => {
                    const isSelected = selectedDeskId === desk.id;
                    const isHighlighted = highlightId === desk.id;
                    const isDragging = draggingDesk === desk.id;
                    const isRotating = rotatingDesk?.id === desk.id;
                    const isResizing = resizingDesk?.id === desk.id;
                    const rotation = desk.rotation ?? 0;

                    let label = desk.label || '—';
                    if (desk.persons.length === 1) {
                        label = desk.persons[0].short_name || desk.persons[0].full_name;
                    } else if (desk.persons.length > 1) {
                        label = desk.persons[0].short_name || desk.persons[0].full_name.split(' ').slice(0, 2).join(' ');
                    }

                    return (
                        <div
                            key={desk.id}
                            className={[
                                'desk-rect',
                                isSelected ? 'desk-selected' : '',
                                isHighlighted ? 'desk-highlighted' : '',
                                isDragging ? 'desk-dragging' : '',
                                isRotating ? 'desk-rotating' : '',
                                isResizing ? 'desk-resizing' : '',
                                (editMode && activeDeskId === desk.id) ? 'desk-active' : '',
                                editMode ? 'desk-editable' : '',
                            ].filter(Boolean).join(' ')}
                            style={{
                                left: desk.x,
                                top: desk.y,
                                width: desk.width,
                                height: desk.height,
                                transform: `rotate(${rotation}deg)`,
                                transformOrigin: `${desk.width / 2}px ${desk.height / 2}px`,
                            }}
                            onMouseDown={(e) => handleDeskMouseDown(e, desk)}
                            onClick={(e) => handleDeskClick(e, desk)}
                            onDoubleClick={(e) => handleDeskDoubleClick(e, desk)}
                            title={editMode
                                ? (desk.persons.map(p => p.full_name).join('\n') || desk.label) + '\n(двойной клик — редактировать)'
                                : (desk.persons.map(p => p.full_name).join('\n') || desk.label) + '\n(двойной клик — подробнее)'
                            }
                        >
                            <div className="desk-label">{label}</div>
                            {desk.persons.length > 1 && (
                                <div className="desk-count">+{desk.persons.length - 1}</div>
                            )}
                            {editMode && (
                                <>
                                    <div className="desk-drag-handle">
                                        <span className="md-icon" style={{ fontSize: 11 }}>open_with</span>
                                    </div>
                                    <div
                                        className="desk-rotate-handle"
                                        onMouseDown={(e) => handleRotateMouseDown(e, desk)}
                                        title="Вращать (зажмите и тяните)"
                                    >
                                        <span className="md-icon" style={{ fontSize: 12 }}>rotate_right</span>
                                    </div>
                                    <div
                                        className="desk-resize-handle"
                                        onMouseDown={(e) => handleResizeMouseDown(e, desk)}
                                        title="Изменить размер"
                                    >
                                        <span className="md-icon" style={{ fontSize: 11 }}>open_in_full</span>
                                    </div>
                                </>
                            )}
                        </div>
                    );
                })}
                {/* Printer elements */}
                {printers.map(printer => {
                    const rotation = printer.rotation ?? 0;
                    const isActive = editMode && activePrinterId === printer.id;
                    const isDragging = draggingPrinter === printer.id;

                    return (
                        <div
                            key={`printer-${printer.id}`}
                            className={[
                                'printer-rect',
                                isDragging ? 'printer-dragging' : '',
                                isActive ? 'printer-active' : '',
                                editMode ? 'printer-editable' : '',
                            ].filter(Boolean).join(' ')}
                            style={{
                                left: printer.x,
                                top: printer.y,
                                width: printer.width,
                                height: printer.height,
                                transform: `rotate(${rotation}deg)`,
                                transformOrigin: `${printer.width / 2}px ${printer.height / 2}px`,
                            }}
                            onMouseDown={(e) => handlePrinterMouseDown(e, printer)}
                            onClick={(e) => handlePrinterClick(e, printer)}
                            onDoubleClick={(e) => handlePrinterDoubleClick(e, printer)}
                            title={
                                editMode
                                    ? 'Двойной клик — редактировать'
                                    : `${printer.name}${printer.location ? ' — ' + printer.location : ''}`
                            }
                        >
                            <span className="md-icon printer-icon">print</span>
                            {editMode && isActive && (
                                <div
                                    className="printer-delete-btn"
                                    onMouseDown={e => { e.stopPropagation(); e.preventDefault(); onPrinterDelete?.(printer.id); setActivePrinterId(null); }}
                                    title="Удалить принтер"
                                >
                                    <span className="md-icon" style={{ fontSize: 12 }}>close</span>
                                </div>
                            )}
                        </div>
                    );
                })}
                {/* Label elements */}
                {labels.map(label => {
                    const rotation = label.rotation ?? 0;
                    const isActive = editMode && activeLabelId === label.id;
                    const isDragging = draggingLabel === label.id;
                    const isRotating = rotatingLabel?.id === label.id;
                    const isResizing = resizingLabel?.id === label.id;
                    const isEditing = editingLabelId === label.id;

                    // fixed font size — text wraps inside the box
                    const fontSize = 14;

                    return (
                        <div
                            key={label.id}
                            className={[
                                'label-rect',
                                isDragging ? 'label-dragging' : '',
                                isRotating ? 'label-rotating' : '',
                                isResizing ? 'label-resizing' : '',
                                isActive ? 'label-active' : '',
                                editMode ? 'label-editable' : '',
                            ].filter(Boolean).join(' ')}
                            style={{
                                left: label.x,
                                top: label.y,
                                width: label.width,
                                height: label.height,
                                transform: `rotate(${rotation}deg)`,
                                transformOrigin: `${label.width / 2}px ${label.height / 2}px`,
                            }}
                            onMouseDown={(e) => handleLabelMouseDown(e, label)}
                            onClick={(e) => handleLabelClick(e, label)}
                            onDoubleClick={(e) => handleLabelDoubleClick(e, label)}
                            title={editMode ? 'Двойной клик — редактировать текст' : label.text}
                        >
                            {isEditing ? (
                                <input
                                    ref={labelInputRef}
                                    className="label-text-input"
                                    value={editingLabelText}
                                    onChange={e => setEditingLabelText(e.target.value)}
                                    onBlur={commitLabelText}
                                    onKeyDown={e => {
                                        if (e.key === 'Enter') { e.preventDefault(); commitLabelText(); }
                                        if (e.key === 'Escape') { setEditingLabelId(null); }
                                    }}
                                    onClick={e => e.stopPropagation()}
                                    onMouseDown={e => e.stopPropagation()}
                                    style={{ fontSize }}
                                />
                            ) : (
                                <div className="label-text" style={{ fontSize }}>
                                    {label.text}
                                </div>
                            )}

                            {editMode && (
                                <>
                                    <div
                                        className="label-rotate-handle"
                                        onMouseDown={(e) => handleLabelRotateMouseDown(e, label)}
                                        title="Вращать (зажмите и тяните)"
                                    >
                                        <span className="md-icon" style={{ fontSize: 12 }}>rotate_right</span>
                                    </div>
                                    <div
                                        className="label-resize-handle"
                                        onMouseDown={(e) => handleLabelResizeMouseDown(e, label)}
                                        title="Изменить размер"
                                    >
                                        <span className="md-icon" style={{ fontSize: 11 }}>open_in_full</span>
                                    </div>
                                    {isActive && (
                                        <div
                                            className="label-delete-btn"
                                            onMouseDown={e => { e.stopPropagation(); e.preventDefault(); onLabelDelete?.(label.id); setActiveLabelId(null); }}
                                            title="Удалить надпись"
                                        >
                                            <span className="md-icon" style={{ fontSize: 12 }}>close</span>
                                        </div>
                                    )}
                                </>
                            )}
                        </div>
                    );
                })}
            </div>

            {/* Zoom controls */}
            <div className="map-controls">
                <button className="map-control-btn" onClick={zoomIn} title="Приблизить">
                    <span className="md-icon">add</span>
                </button>
                <div className="map-zoom-label">{Math.round(zoom * 100)}%</div>
                <button className="map-control-btn" onClick={zoomOut} title="Отдалить">
                    <span className="md-icon">remove</span>
                </button>
                <div className="map-control-divider" />
                <button className="map-control-btn" onClick={resetView} title="По умолчанию">
                    <span className="md-icon">fit_screen</span>
                </button>
            </div>

            {/* Background controls (edit mode only) */}
            {editMode && (
                <div className="map-bg-controls">
                    <input
                        ref={bgFileRef}
                        type="file"
                        accept=".png,.jpg,.jpeg,.svg,image/png,image/jpeg,image/svg+xml"
                        style={{ display: 'none' }}
                        onChange={handleBgUpload}
                    />
                    <button
                        className="map-control-btn map-bg-btn"
                        onClick={() => bgFileRef.current?.click()}
                        title="Загрузить фон (PNG, JPG, SVG)"
                    >
                        <span className="md-icon">wallpaper</span>
                        <span className="map-bg-btn-label">{bgImage ? 'Сменить фон' : 'Фон'}</span>
                    </button>
                    {bgImage && (
                        <button
                            className="map-control-btn map-bg-btn map-bg-remove"
                            onClick={handleBgRemove}
                            title="Убрать фон"
                        >
                            <span className="md-icon">close</span>
                        </button>
                    )}
                </div>
            )}
        </div>
    );
});

export default OfficeMap;