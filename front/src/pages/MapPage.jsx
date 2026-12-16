import { useState, useEffect, useCallback, useRef } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { mapApi, labelApi, printerApi } from '../api/client';
import TopBar from '../components/TopBar';
import SearchBar from '../components/SearchBar';
import OfficeMap from '../components/OfficeMap';
import DeskViewModal from '../components/DeskViewModal';
import FeedbackModal from '../components/FeeadbackModal';
import { useAuth } from '../context/AuthContext';
import PrinterViewModal from '../components/PrinterViewModal';

export default function MapPage() {
    const { mapId } = useParams();
    const { user, loading: authLoading } = useAuth();
    const navigate = useNavigate();
    const mapRef = useRef(null);
    const [officeMap, setOfficeMap] = useState(null);
    const [desks, setDesks] = useState([]);
    const [labels, setLabels] = useState([]);
    const [printers, setPrinters] = useState([]);
    const [selectedPrinter, setSelectedPrinter] = useState(null);
    const [bgImage, setBgImage] = useState(undefined);
    const [selectedDesk, setSelectedDesk] = useState(null);
    const [focusDeskId, setFocusDeskId] = useState(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const [showFeedback, setShowFeedback] = useState(false);

    const canEdit = user && ['admin', 'mod'].includes(user.role);

    useEffect(() => {
        if (authLoading || !user) return;

        let cancelled = false;

        setLoading(true);
        setError(null);

        Promise.all([
            mapApi.getMap(mapId),
            mapApi.getDesks(mapId),
            labelApi.getAll(mapId),
            printerApi.getAll(mapId),
        ])
            .then(([mapData, desksData, labelsData, printersData]) => {
                if (cancelled) return;

                setOfficeMap(mapData);
                setDesks(desksData);
                setBgImage(mapData.background ?? null);
                setLabels(labelsData);
                setPrinters(printersData);
            })
            .catch((error) => {
                if (!cancelled) {
                    console.error('Не удалось загрузить карту:', error);
                    setError(error.message || 'Не удалось загрузить карту');
                }
            })
            .finally(() => {
                if (!cancelled) {
                    setLoading(false);
                }
            });

        return () => {
            cancelled = true;
        };
    }, [authLoading, user, mapId]);

    const handleSelectPrinter = useCallback((printer) => {
        setSelectedPrinter(printer);
    }, []);

    const handleSelectDesk = useCallback((desk) => {
        setFocusDeskId(desk.id);
        setTimeout(() => setFocusDeskId(null), 2200);

        const cx = desk.x + (desk.width ?? 100) / 2;
        const cy = desk.y + (desk.height ?? 50) / 2;
        mapRef.current?.panToDesk(cx, cy);

    }, []);

    return (
        <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>

            <TopBar
                title={officeMap?.name || 'Карта'}
                actions={
                    <>
                        <button
                            className="btn btn-ghost"
                            style={{ padding: '6px 14px', fontSize: 13 }}
                            onClick={() => navigate('/')}
                            title="К списку карт"
                        >
                            <span
                                className="md-icon"
                                style={{ fontSize: 16 }}
                            >
                                arrow_back
                            </span>
                            К картам
                        </button>

                        {canEdit && (
                            <button
                                className="btn btn-ghost"
                                style={{ padding: '6px 14px', fontSize: 13 }}
                                onClick={() => navigate(`/maps/${mapId}/edit`)}
                                title="Открыть редактор карты"
                            >
                                <span
                                    className="md-icon"
                                    style={{ fontSize: 16 }}
                                >
                                    edit
                                </span>
                                Редактор
                            </button>
                        )}

                        <button
                            className="btn btn-ghost"
                            style={{ padding: '6px 14px', fontSize: 13 }}
                            onClick={() => setShowFeedback(true)}
                            title="Сообщить об ошибке"
                        >
                            <span
                                className="md-icon"
                                style={{ fontSize: 16 }}
                            >
                                bug_report
                            </span>
                            Сообщить об ошибке
                        </button>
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
                    onDeskClick={setSelectedDesk}
                    onPrinterDoubleClick={setSelectedPrinter}
                    bgImageExternal={bgImage}
                />
            )}

            {selectedDesk && (
                <DeskViewModal
                    desk={selectedDesk}
                    onClose={() => setSelectedDesk(null)}
                />
            )}

            {showFeedback && (
                <FeedbackModal onClose={() => setShowFeedback(false)} />
            )}

            {selectedPrinter && (
                <PrinterViewModal
                    printer={selectedPrinter}
                    onClose={() => setSelectedPrinter(null)}
                />
            )}
        </div>
    );
}
