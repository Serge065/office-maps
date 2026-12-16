import { Navigate, Outlet, useLocation } from "react-router-dom";
import { useAuth } from "../context/AuthContext";

export default function ProtectedRoute({ adminOnly, editorOnly }) {
    const {user, loading} = useAuth()
    const location = useLocation();

    if (loading) {
        return <div className="page-loading">Проверка авторизации...</div>
    }

    if (!user) {
        return <Navigate to="/login" replace state={({from: location})}/>
    }

    if (adminOnly && user.role !== "admin") {
        return <Navigate to="/" replace/>
    }

    if (editorOnly && !["admin", "mod"].includes(user.role)) {
        return <Navigate to="/" replace/>
    }

    return <Outlet/>
}