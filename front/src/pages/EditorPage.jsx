import { useState, useEffect, useCallback, useRef } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import TopBar from '../components/TopBar';
import SearchBar from '../components/SearchBar';
import OfficeMap from '../components/OfficeMap';
import DeskEditModal from '../components/DeskEditModal';
import { mapApi, labelApi, printerApi } from '../api/client';
import PrinterEditModal from '../components/PrinterEditModal';

export default function EditorPage() {
    const { mapId } = useParams();
    const { user, loading: authLoading } = useAuth();
    const navigate = useNavigate();
    const [officeMap, setOfficeMap] = useState(null);
    const [error, setError] = useState(null);

    const [desks, setDesks] = useState([]);
    const desksRef = useRef(desks);
    useEffect(() => { desksRef.current = desks; }, [desks]);

    const [labels, setLabels] = useState([]);
    const labelsRef = useRef(labels);
    useEffect(() => { labelsRef.current = labels; }, [labels]);

    const mapRef = useRef(null);

    const [bgImage, setBgImage] = useState(undefined);

    const undoStackRef = useRef([]);
    const isUndoingRef = useRef(false);

    const [loading, setLoading] = useState(true);
    const [editingDesk, setEditingDesk] = useState(null);
    const [isNewDesk, setIsNewDesk] = useState(false);
    const [focusDeskId, setFocusDeskId] = useState(null);
    const [printers, setPrinters] = useState([]);
    const printersRef = useRef(printers);
    useEffect(() => { printersRef.current = printers; }, [printers]);

    const [editingPrinter, setEditingPrinter] = useState(null);
    const [isNewPrinter, setIsNewPrinter] = useState(false);
    const [createMenuOpen, setCreateMenuOpen] = useState(false);
    const createMenuRef = useRef(null);

    useEffect(() => {
        if (!createMenuOpen) return;
        const handler = (e) => {
            if (createMenuRef.current && !createMenuRef.current.contains(e.target)) {
                setCreateMenuOpen(false);
            }
        };
        document.addEventListener('mousedown', handler);
        return () => document.removeEventListener('mousedown', handler);
    }, [createMenuOpen]);

    useEffect(() => {
        if (!authLoading && !user) navigate('/login');
    }, [user, authLoading, navigate]);

    useEffect(() => {
        if (!user) return;
        if (!['admin', 'mod'].includes(user.role)) {
            navigate(`/maps/${mapId}`, { replace: true });
            return;
        }

        let cancelled = false;

        setLoading(true);
        setError(null);
        undoStackRef.current = [];

        Promise.all([
            mapApi.getMap(mapId),
            mapApi.getDesks(mapId),
            labelApi.getAll(mapId),
            printerApi.getAll(mapId),
        ]).then(([mapData, desksData, labelsData, printersData]) => {
            if (cancelled) return;
            setOfficeMap(mapData);
            setDesks(desksData);
            desksRef.current = desksData;
            setBgImage(mapData.background ?? null);
            setLabels(labelsData);
            labelsRef.current = labelsData;
            setPrinters(printersData);
            printersRef.current = printersData;
        }).catch((e) => {
            console.error('Не удалось загрузить карту:', e);
            if (!cancelled) setError(e.message || 'Не удалось загрузить карту');
        })
            .finally(() => {
                if (!cancelled) setLoading(false);
            });

        return () => {
            cancelled = true;
        };
    }, [user, authLoading, mapId, navigate]);

    const handleBgChange = useCallback(async (dataUrl) => {
        setBgImage(dataUrl);
        try {
            await mapApi.saveBg(mapId, { data: dataUrl });
        } catch (e) {
            console.error('Failed to save background:', e);
        }
    }, [mapId]);


    const handleDeskClick = useCallback((desk) => {
        setIsNewDesk(false);
        setEditingDesk(desk);
    }, []);


    const handleMapClick = useCallback(({ x, y }) => {
        setIsNewDesk(true);
        setEditingDesk({ id: null, label: '', persons: [], x, y, width: 100, height: 50, rotation: 0 });
    }, []);

    const handleAddDeskClick = useCallback(() => {
        setCreateMenuOpen(false);
        const center = mapRef.current?.getVisibleCenter() ?? { x: 400, y: 300 };
        setIsNewDesk(true);
        setEditingDesk({ id: null, label: '', persons: [], x: Math.round(center.x - 50), y: Math.round(center.y - 25), width: 50, height: 50, rotation: 0 });
    }, []);

    const handleAddLabelClick = useCallback(async () => {
        setCreateMenuOpen(false);
        const center = mapRef.current?.getVisibleCenter() ?? { x: 400, y: 300 };
        const body = {
            text: 'Надпись',
            x: Math.round(center.x - 60),
            y: Math.round(center.y - 20),
            width: 120,
            height: 40,
            rotation: 0,
        };
        try {
            const created = await labelApi.create(mapId, body);
            setLabels(ls => [...ls, created]);
        } catch (e) {
            console.error('Failed to create label:', e);
        }
    }, [mapId]);

    const handleAddPrinterClick = useCallback(() => {
        setCreateMenuOpen(false);
        const center = mapRef.current?.getVisibleCenter() ?? { x: 400, y: 300 };
        setIsNewPrinter(true);
        setEditingPrinter({
            id: null,
            name: '',
            location: '',
            ip_address: '',
            x: Math.round(center.x - 25),
            y: Math.round(center.y - 25),
            width: 50,
            height: 50,
            rotation: 0,
        });
    }, []);

    const handlePrinterMove = useCallback((id, x, y) => {
        setPrinters(ps => ps.map(p => p.id === id ? { ...p, x, y } : p));
    }, []);

    const handlePrinterMoveDone = useCallback(async (id) => {
        const printer = printersRef.current.find(p => p.id === id);
        if (!printer) return;
        try {
            await printerApi.updatePosition(id, { x: printer.x, y: printer.y, rotation: printer.rotation ?? 0 });
        } catch (e) {
            console.error('Failed to save printer position:', e);
        }
    }, []);

    const handlePrinterEdit = useCallback((printer) => {
        setIsNewPrinter(false);
        setEditingPrinter(printer);
    }, []);

    const handlePrinterDelete = useCallback(async (id) => {
        setPrinters(ps => ps.filter(p => p.id !== id));
        try {
            await printerApi.delete(id);
        } catch (e) {
            console.error('Failed to delete printer:', e);
        }
    }, []);

    const handlePrinterSave = useCallback(async ({ name, location, ip_address }) => {
        if (isNewPrinter) {
            const created = await printerApi.create(mapId, {
                name,
                location,
                ip_address,
                x: editingPrinter.x,
                y: editingPrinter.y,
                width: 50,
                height: 50,
                rotation: 0,
            });
            setPrinters(ps => [...ps, created]);
        } else {
            const updated = await printerApi.update(editingPrinter.id, {
                name,
                location,
                ip_address,
                x: editingPrinter.x,
                y: editingPrinter.y,
                width: editingPrinter.width,
                height: editingPrinter.height,
                rotation: editingPrinter.rotation ?? 0,
            });
            setPrinters(ps => ps.map(p => p.id === updated.id ? updated : p));
        }
    }, [isNewPrinter, editingPrinter, mapId]);

    const pushUndo = useCallback(() => {
        undoStackRef.current = [...undoStackRef.current.slice(-49), desksRef.current.map(d => ({ ...d }))];
    }, []);



    const handleDeskRotate = useCallback((deskId, rotation) => {
        setDesks(ds => ds.map(d => d.id === deskId ? { ...d, rotation } : d));
    }, []);

    const handleDeskRotateDone = useCallback(async (deskId) => {
        pushUndo();
        const desk = desksRef.current.find(d => d.id === deskId);
        if (!desk) return;
        try {
            await mapApi.updateDeskPosition(deskId, { x: desk.x, y: desk.y, rotation: desk.rotation ?? 0 });
        } catch (e) {
            console.error('Failed to save desk rotation:', e);
        }
    }, [pushUndo]);



    const handleDeskMove = useCallback((deskId, x, y) => {
        setDesks(ds => ds.map(d => d.id === deskId ? { ...d, x, y } : d));
    }, []);

    const handleDeskMoveDone = useCallback(async (deskId) => {
        pushUndo();
        const desk = desksRef.current.find(d => d.id === deskId);
        if (!desk) return;
        try {
            await mapApi.updateDeskPosition(deskId, { x: desk.x, y: desk.y, rotation: desk.rotation ?? 0 });
        } catch (e) {
            console.error('Failed to save desk position:', e);
        }
    }, [pushUndo]);



    const handleDeskResize = useCallback((deskId, width, height) => {
        setDesks(ds => ds.map(d => d.id === deskId ? { ...d, width, height } : d));
    }, []);

    const handleDeskResizeDone = useCallback(async (deskId) => {
        pushUndo();
        const desk = desksRef.current.find(d => d.id === deskId);
        if (!desk) return;
        try {
            await mapApi.updateDesk(deskId, {
                label: desk.label,
                x: desk.x,
                y: desk.y,
                width: desk.width,
                height: desk.height,
                rotation: desk.rotation ?? 0,
                persons: desk.persons,
            });
        } catch (e) {
            console.error('Failed to save desk size:', e);
        }
    }, [pushUndo]);

    // ── Label move / rotate / resize / delete / text edit ───────────

    const handleLabelMove = useCallback((id, x, y) => {
        setLabels(ls => ls.map(l => l.id === id ? { ...l, x, y } : l));
    }, []);

    const handleLabelMoveDone = useCallback(async (id) => {
        const label = labelsRef.current.find(l => l.id === id);
        if (!label) return;
        try {
            await labelApi.updatePosition(id, { x: label.x, y: label.y, rotation: label.rotation ?? 0 });
        } catch (e) {
            console.error('Failed to save label position:', e);
        }
    }, []);

    const handleLabelRotate = useCallback((id, rotation) => {
        setLabels(ls => ls.map(l => l.id === id ? { ...l, rotation } : l));
    }, []);

    const handleLabelRotateDone = useCallback(async (id) => {
        const label = labelsRef.current.find(l => l.id === id);
        if (!label) return;
        try {
            await labelApi.updatePosition(id, { x: label.x, y: label.y, rotation: label.rotation ?? 0 });
        } catch (e) {
            console.error('Failed to save label rotation:', e);
        }
    }, []);

    const handleLabelResize = useCallback((id, width, height) => {
        setLabels(ls => ls.map(l => l.id === id ? { ...l, width, height } : l));
    }, []);

    const handleLabelResizeDone = useCallback(async (id) => {
        const label = labelsRef.current.find(l => l.id === id);
        if (!label) return;
        try {
            await labelApi.updateSize(id, {
                text: label.text,
                x: label.x,
                y: label.y,
                width: label.width,
                height: label.height,
                rotation: label.rotation ?? 0,
            });
        } catch (e) {
            console.error('Failed to save label size:', e);
        }
    }, []);

    const handleLabelDelete = useCallback(async (id) => {
        setLabels(ls => ls.filter(l => l.id !== id));
        try {
            await labelApi.delete(id);
        } catch (e) {
            console.error('Failed to delete label:', e);
        }
    }, []);

    const handleLabelTextChange = useCallback(async (id, text) => {
        setLabels(ls => ls.map(l => l.id === id ? { ...l, text } : l));
        try {
            await labelApi.updateText(id, text);
        } catch (e) {
            console.error('Failed to save label text:', e);
        }
    }, []);

    const handleSave = useCallback(async ({ label, persons }) => {
        pushUndo();
        if (isNewDesk) {
            const created = await mapApi.createDesk(mapId, {
                label,
                x: editingDesk.x,
                y: editingDesk.y,
                width: 90,
                height: 50,
                rotation: 0,
                persons,
            });
            setDesks(ds => [...ds, created]);
        } else {
            const updated = await mapApi.updateDesk(editingDesk.id, {
                label,
                x: editingDesk.x,
                y: editingDesk.y,
                width: editingDesk.width,
                height: editingDesk.height,
                rotation: editingDesk.rotation ?? 0,
                persons,
            });
            setDesks(ds => ds.map(d => d.id === updated.id ? updated : d));
        }
    }, [isNewDesk, editingDesk, mapId, pushUndo]);

    const handleDelete = useCallback(async (deskId) => {
        pushUndo();
        await mapApi.deleteDesk(deskId);
        setDesks(ds => ds.filter(d => d.id !== deskId));
    }, [pushUndo]);


    useEffect(() => {
        const handler = (e) => {
            if (!(e.ctrlKey && e.key === 'z')) return;
            const tag = document.activeElement?.tagName;
            if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT') return;
            const stack = undoStackRef.current;
            if (stack.length === 0) return;
            const prev = stack[stack.length - 1];
            undoStackRef.current = stack.slice(0, -1);
            isUndoingRef.current = true;

            setDesks(prev);
            desksRef.current = prev;
            isUndoingRef.current = false;
        };
        window.addEventListener('keydown', handler);
        return () => window.removeEventListener('keydown', handler);
    }, []);

    const handleSelectDesk = useCallback((desk) => {
        setFocusDeskId(desk.id);
        setTimeout(() => setFocusDeskId(null), 2200);

        const cx = desk.x + (desk.width ?? 100) / 2;
        const cy = desk.y + (desk.height ?? 50) / 2;
        mapRef.current?.panToDesk(cx, cy);

    }, []);

    const handleSelectPrinter = useCallback((printer) => {
        const cx = printer.x + (printer.width ?? 50) / 2;
        const cy = printer.y + (printer.height ?? 50) / 2;
        mapRef.current?.panToDesk(cx, cy);
    }, []);

    if (authLoading || !user) return null;

    return (
        <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
            <TopBar
                title={officeMap ? `Редактор — ${officeMap.name}` : 'Редактор карты'}
                actions={
                    <>
                        <button
                            className="btn btn-ghost"
                            style={{ padding: '6px 14px', fontSize: 13 }}
                            onClick={() => navigate('/')}
                            title="К списку карт"
                        >
                            <span className="md-icon" style={{ fontSize: 16 }}>arrow_back</span>
                            К картам
                        </button>

                        <button
                            className="btn btn-ghost"
                            style={{ padding: '6px 14px', fontSize: 13 }}
                            onClick={() => navigate(`/maps/${mapId}`)}
                            title="Перейти к просмотру карты"
                        >
                            <span className="md-icon" style={{ fontSize: 16 }}>map</span>
                            Обычная карта
                        </button>

                        <div className="create-menu" ref={createMenuRef}>
                            <button
                                className="btn btn-primary"
                                style={{ padding: '6px 14px', fontSize: 13 }}
                                onClick={() => setCreateMenuOpen(o => !o)}
                            >
                                <span className="md-icon" style={{ fontSize: 16 }}>add</span>
                                Создать
                                <span className="md-icon" style={{ fontSize: 16 }}>
                                    {createMenuOpen ? 'expand_less' : 'expand_more'}
                                </span>
                            </button>
                            {createMenuOpen && (
                                <div className="create-menu-dropdown">
                                    <button className="create-menu-item" onClick={handleAddDeskClick}>Стол</button>
                                    <button className="create-menu-item" onClick={handleAddLabelClick}>Надпись</button>
                                    <button className="create-menu-item" onClick={handleAddPrinterClick}>Принтер</button>
                                </div>
                            )}
                        </div>

                        {user.role === 'admin' && (
                            <button
                                className="btn btn-ghost"
                                style={{ padding: '6px 14px', fontSize: 13, marginLeft: 4 }}
                                onClick={() => navigate('/admin')}
                            >
                                <span className="md-icon" style={{ fontSize: 16 }}>settings</span>
                                Данные
                            </button>
                        )}
                    </>
                }
            >
                <SearchBar
                    desks={desks}
                    printers={printers}
                    onSelectDesk={handleSelectDesk}
                    onSelectPrinter={handleSelectPrinter}
                />
            </TopBar>

            {loading ? (
                <div className="page-loading">
                    <span className="md-icon" style={{ fontSize: 32, animation: 'spin 1s linear infinite' }}>sync</span>
                    Загрузка карты...
                </div>
            ) : error ? (
                <div className="page-loading" style={{ flexDirection: 'column', gap: 16 }}>
                    <span className="md-icon" style={{ fontSize: 40, color: 'var(--md-sys-color-error)' }}>error_outline</span>
                    <span>{error}</span>
                    <button className="btn btn-secondary" onClick={() => navigate('/')}>
                        <span className="md-icon" style={{ fontSize: 16 }}>arrow_back</span>
                        К картам
                    </button>
                </div>
            ) : (
                <OfficeMap
                    ref={mapRef}
                    desks={desks}
                    labels={labels}
                    printers={printers}

                    selectedDeskId={focusDeskId}
                    onDeskClick={handleDeskClick}
                    editMode

                    onDeskMove={handleDeskMove}
                    onDeskMoveDone={handleDeskMoveDone}
                    onDeskRotate={handleDeskRotate}
                    onDeskRotateDone={handleDeskRotateDone}
                    onDeskResize={handleDeskResize}
                    onDeskResizeDone={handleDeskResizeDone}

                    onMapClick={handleMapClick}
                    onDeleteDesk={handleDelete}
                    onBgChange={handleBgChange}
                    bgImageExternal={bgImage}

                    onLabelMove={handleLabelMove}
                    onLabelMoveDone={handleLabelMoveDone}
                    onLabelRotate={handleLabelRotate}
                    onLabelRotateDone={handleLabelRotateDone}
                    onLabelResize={handleLabelResize}
                    onLabelResizeDone={handleLabelResizeDone}
                    onLabelDelete={handleLabelDelete}
                    onLabelTextChange={handleLabelTextChange}

                    onPrinterMove={handlePrinterMove}
                    onPrinterMoveDone={handlePrinterMoveDone}
                    onPrinterDelete={handlePrinterDelete}
                    onPrinterEdit={handlePrinterEdit}
                />
            )}

            {editingDesk !== null && (
                <DeskEditModal
                    desk={isNewDesk ? null : editingDesk}
                    onSave={handleSave}
                    onDelete={handleDelete}
                    onClose={() => setEditingDesk(null)}
                />
            )}

            {editingPrinter !== null && (
                <PrinterEditModal
                    printer={isNewPrinter ? null : editingPrinter}
                    onSave={handlePrinterSave}
                    onDelete={handlePrinterDelete}
                    onClose={() => setEditingPrinter(null)}
                />
            )}
        </div>
    );
}
