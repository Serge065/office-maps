import { useState, useEffect, useCallback, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import { mapApi, labelApi, printerApi } from '../api/client';
import TopBar from '../components/TopBar';
import SearchBar from '../components/SearchBar';
import OfficeMap from '../components/OfficeMap';
import DeskViewModal from '../components/DeskViewModal';
import FeedbackModal from '../components/FeeadbackModal';
import { useAuth } from '../context/AuthContext';
import PrinterViewModal from '../components/PrinterViewModal';

export default function HomePage() {
    const { user, loading: authLoading, logout } = useAuth();
    const navigate = useNavigate();
    const mapRef = useRef(null);
    const [desks, setDesks] = useState([]);
    const [labels, setLabels] = useState([]);
    const [printers, setPrinters] = useState([]);
    const [selectedPrinter, setSelectedPrinter] = useState(null);
    const [bgImage, setBgImage] = useState(undefined);
    const [selectedDesk, setSelectedDesk] = useState(null);
    const [focusDeskId, setFocusDeskId] = useState(null);
    const [loading, setLoading] = useState(true);
    const [showFeedback, setShowFeedback] = useState(false);


    useEffect(() => {
        if (authLoading || !user) return;

        let cancelled = false;

        setLoading(true);

        Promise.all([
            mapApi.getDesks(),
            mapApi.getBg(),
            labelApi.getAll(),
            printerApi.getAll(),
        ])
            .then(([desksData, bgData, labelsData, printersData]) => {
                if (cancelled) return;

                setDesks(desksData);
                setBgImage(bgData?.data ?? null);
                setLabels(labelsData);
                setPrinters(printersData);
            })
            .catch((error) => {
                if (!cancelled) {
                    console.error('Не удалось загрузить карту:', error);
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
    }, [authLoading, user]);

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
                actions={
                    <>
                        {user.role === 'admin' && (
                            <button
                                className="btn btn-ghost"
                                style={{ padding: '6px 14px', fontSize: 13 }}
                                onClick={() => navigate('/editor')}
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
                <div style={{ flex: 1, display: 'flex', alignItems: 'center', justifyContent: 'center', color: 'var(--md-sys-color-on-surface-variant)' }}>
                    <span className="md-icon" style={{ fontSize: 32, marginRight: 12 }}>sync</span>
                    Загрузка карты...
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