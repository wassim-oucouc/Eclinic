<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Comptes - Clinique Digital</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        @keyframes scaleIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }
        .animate-slide-up { animation: slideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1); }
        .animate-fade-in { animation: fadeIn 0.5s cubic-bezier(0.16, 1, 0.3, 1); }
        .animate-float { animation: float 3s ease-in-out infinite; }
        .animate-scale-in { animation: scaleIn 0.4s cubic-bezier(0.16, 1, 0.3, 1); }

        :root {
            --slate-50: #f8fafc;
            --slate-100: #f1f5f9;
            --slate-200: #e2e8f0;
            --slate-300: #cbd5e1;
            --slate-400: #94a3b8;
            --slate-500: #64748b;
            --slate-600: #475569;
            --slate-700: #334155;
            --slate-800: #1e293b;
            --slate-900: #0f172a;
            --teal-50: #f0fdfa;
            --teal-100: #ccfbf1;
            --teal-200: #99f6e4;
            --teal-300: #5eead4;
            --teal-400: #2dd4bf;
            --teal-500: #14b8a6;
            --teal-600: #0d9488;
            --cyan-50: #ecfeff;
            --cyan-100: #cffafe;
            --cyan-400: #22d3ee;
            --cyan-500: #06b6d4;
        }

        body {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 50%, #e2e8f0 100%);
        }

        .card-hover {
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .card-hover:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 40px -12px rgba(15, 23, 42, 0.08), 0 8px 16px -8px rgba(15, 23, 42, 0.04);
        }

        ::-webkit-scrollbar {
            width: 10px;
            height: 10px;
        }

        ::-webkit-scrollbar-track {
            background: var(--slate-100);
            border-radius: 10px;
        }

        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, var(--teal-400), var(--cyan-400));
            border-radius: 10px;
            border: 2px solid var(--slate-100);
        }

        ::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, var(--teal-500), var(--cyan-500));
        }

        .premium-gradient {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
        }

        .premium-gradient-soft {
            background: linear-gradient(135deg, #14b8a6 0%, #22d3ee 100%);
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .row-hover {
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .row-hover:hover {
            background: linear-gradient(90deg, rgba(240, 253, 250, 0.5) 0%, rgba(236, 254, 255, 0.5) 100%);
            transform: translateX(4px);
        }

        .premium-shadow {
            box-shadow: 0 4px 24px -4px rgba(15, 23, 42, 0.08), 0 2px 8px -2px rgba(15, 23, 42, 0.04);
        }

        .premium-shadow-lg {
            box-shadow: 0 20px 60px -12px rgba(15, 23, 42, 0.12), 0 8px 24px -8px rgba(15, 23, 42, 0.08);
        }

        .tab {
            padding: 10px 20px;
            background: none;
            border: none;
            color: #64748b;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            border-bottom: 2px solid transparent;
        }

        .tab.active {
            color: #06b6d4;
            border-bottom: 2px solid #06b6d4;
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
        }

        /* Added modal styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 100;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(15, 23, 42, 0.5);
            backdrop-filter: blur(4px);
        }

        .modal.active {
            display: flex;
            align-items: center;
            justify-content: center;
            animation: fadeIn 0.3s ease-out;
        }

        .modal-content {
            background: white;
            border-radius: 1rem;
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            animation: scaleIn 0.3s ease-out;
        }

        .btn {
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-weight: 600;
            transition: all 0.2s;
            cursor: pointer;
            border: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(6, 182, 212, 0.3);
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #475569;
        }

        .btn-secondary:hover {
            background: #cbd5e1;
        }

        .btn-danger {
            background: #ef4444;
            color: white;
        }

        .btn-danger:hover {
            background: #dc2626;
        }

        .btn-sm {
            padding: 0.375rem 0.75rem;
            font-size: 0.875rem;
        }
    </style>
</head>
<body class="min-h-screen">

<!-- Sidebar -->
<aside class="fixed left-0 top-0 h-full w-72 glass-effect premium-shadow-lg z-50 border-r border-slate-200/60">
    <div class="p-6 border-b border-slate-200/60">
        <div class="flex items-center gap-3">
            <div class="w-14 h-14 premium-gradient rounded-2xl flex items-center justify-center premium-shadow animate-float">
                <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                </svg>
            </div>
            <div>
                <h2 class="font-bold text-slate-800 text-xl tracking-tight">Admin Panel</h2>
                <p class="text-xs text-teal-600 font-medium">Clinique Digital</p>
            </div>
        </div>
    </div>

    <div class="p-6 border-b border-slate-200/60">
        <div class="flex items-center gap-3 mb-3">
            <div class="w-12 h-12 premium-gradient rounded-xl flex items-center justify-center text-white font-bold text-lg premium-shadow">
                AD
            </div>
            <div>
                <p class="font-bold text-slate-800 tracking-tight">Admin</p>
                <p class="text-xs text-slate-500 font-medium">Administrateur</p>
            </div>
        </div>
    </div>

    <nav class="p-4">
        <div class="space-y-1">
            <a href="admin-dashboard.jsp" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z"></path>
                </svg>
                <span>Gestion</span>
            </a>

            <a href="admin-statistics.jsp" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
                </svg>
                <span>Statistiques</span>
            </a>

            <a href="admin-plannings.jsp" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                </svg>
                <span>Plannings</span>
            </a>

            <div class="my-4 border-t border-slate-200/60"></div>

            <a href="/admin/accounts" class="flex items-center gap-3 px-4 py-3 rounded-xl premium-gradient text-white premium-shadow font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                </svg>
                <span>Utilisateurs</span>
            </a>

            <a href="/admin/department" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                </svg>
                <span>Départements</span>
            </a>

            <a href="/admin/specialite" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"></path>
                </svg>
                <span>Spécialités</span>
            </a>

            <a href="admin-settings.jsp" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"></path>
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                </svg>
                <span>Paramètres</span>
            </a>
        </div>

        <div class="mt-8 pt-6 border-t border-slate-200/60">
            <a href="logout.jsp" class="flex items-center gap-3 px-4 py-3 rounded-xl text-red-600 hover:bg-red-50 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"></path>
                </svg>
                <span>Déconnexion</span>
            </a>
        </div>
    </nav>
</aside>

<!-- Main Content -->
<main class="ml-72 p-8">
    <header class="mb-8 animate-slide-up">
        <div class="flex items-center justify-between">
            <div>
                <h1 class="text-4xl font-bold text-slate-900 mb-2 tracking-tight">Gestion des Comptes</h1>
                <p class="text-slate-600 font-medium">Créez, modifiez et gérez tous les comptes utilisateurs</p>
            </div>
        </div>
    </header>

    <!-- Messages de succès et d'erreur -->
    <c:if test="${param.success == 'created'}">
        <div class="bg-teal-50 border-l-4 border-teal-500 p-4 mb-4 rounded-r-lg animate-fade-in">
            <div class="flex items-center">
                <svg class="w-5 h-5 text-teal-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                <span class="text-teal-800 font-medium">Compte créé avec succès!</span>
            </div>
        </div>
    </c:if>

    <!-- Section de création de comptes -->
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 mb-8 animate-fade-in premium-shadow">
        <h2 class="text-2xl font-bold text-slate-900 mb-6 tracking-tight">Créer un Nouveau Compte</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <a href="${pageContext.request.contextPath}/admin/accounts?action=createForm&type=PATIENT" class="card-hover glass-effect rounded-2xl p-6 text-center premium-shadow">
                <div class="flex flex-col items-center">
                    <div class="w-16 h-16 premium-gradient rounded-2xl flex items-center justify-center mb-4 premium-shadow">
                        <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                        </svg>
                    </div>
                    <h3 class="text-xl font-bold text-slate-900 mb-2">Patient</h3>
                    <p class="text-slate-600 text-sm">Créer un compte patient</p>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/admin/accounts?action=createForm&type=DOCTOR" class="card-hover glass-effect rounded-2xl p-6 text-center premium-shadow">
                <div class="flex flex-col items-center">
                    <div class="w-16 h-16 premium-gradient rounded-2xl flex items-center justify-center mb-4 premium-shadow">
                        <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                        </svg>
                    </div>
                    <h3 class="text-xl font-bold text-slate-900 mb-2">Docteur</h3>
                    <p class="text-slate-600 text-sm">Créer un compte docteur</p>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/admin/accounts?action=createForm&type=STAFF" class="card-hover glass-effect rounded-2xl p-6 text-center premium-shadow">
                <div class="flex flex-col items-center">
                    <div class="w-16 h-16 premium-gradient rounded-2xl flex items-center justify-center mb-4 premium-shadow">
                        <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                        </svg>
                    </div>
                    <h3 class="text-xl font-bold text-slate-900 mb-2">Staff</h3>
                    <p class="text-slate-600 text-sm">Créer un compte staff</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Liste des comptes avec onglets -->
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 mb-8 animate-fade-in premium-shadow">
        <div class="flex items-center justify-between mb-6">
            <h2 class="text-2xl font-bold text-slate-900 tracking-tight">Liste des Comptes</h2>
        </div>

        <!-- Restructured tabs with better styling -->
        <div class="flex gap-2 mb-6 border-b border-slate-200">
            <button class="tab active" onclick="showTab('patients')">
                <svg class="w-4 h-4 inline-block mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                </svg>
                Patients
            </button>
            <button class="tab" onclick="showTab('doctors')">
                <svg class="w-4 h-4 inline-block mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                </svg>
                Docteurs
            </button>
            <button class="tab" onclick="showTab('staff')">
                <svg class="w-4 h-4 inline-block mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                </svg>
                Staff
            </button>
        </div>

        <!-- Patients Tab with improved table structure -->
        <div id="patients" class="tab-content active">
            <div class="overflow-x-auto">
                <table class="w-full">
                    <thead>
                    <tr class="border-b-2 border-slate-200">
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Nom</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Email</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">CIN</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Téléphone</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Status</th>
                        <th class="text-center py-4 px-4 font-bold text-slate-700">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${patients}" var="patient">
                        <tr class="row-hover border-b border-slate-100">
                            <td class="py-4 px-4 font-medium text-slate-800">${patient.nom}</td>
                            <td class="py-4 px-4 text-slate-600">${patient.email}</td>
                            <td class="py-4 px-4 text-slate-600">${patient.cin}</td>
                            <td class="py-4 px-4 text-slate-600">${patient.telephone}</td>
                            <td class="py-4 px-4">
                                <span class="${patient.actif ? 'bg-teal-100 text-teal-800' : 'bg-red-100 text-red-800'} px-3 py-1 rounded-full text-sm font-semibold">
                                        ${patient.actif ? 'Actif' : 'Inactif'}
                                </span>
                            </td>
                            <td class="py-4 px-4">
                                <div class="flex items-center justify-center gap-2">
                                    <button onclick="openUpdateModal('patient', ${patient.id})" class="btn btn-primary btn-sm">
                                        <svg class="w-4 h-4 inline-block mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                                        </svg>
                                        Modifier
                                    </button>
                                    <button onclick="confirmDelete('PATIENT', ${patient.id})" class="btn btn-danger btn-sm">
                                        <svg class="w-4 h-4 inline-block mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                                        </svg>
                                        Supprimer
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Doctors Tab with improved table structure and consistent actions -->
        <div id="doctors" class="tab-content">
            <div class="overflow-x-auto">
                <table class="w-full">
                    <thead>
                    <tr class="border-b-2 border-slate-200">
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Prénom</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Nom</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Email</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Matricule</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Titre</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Spécialité</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Status</th>
                        <th class="text-center py-4 px-4 font-bold text-slate-700">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${doctors}" var="doctor">
                        <tr class="row-hover border-b border-slate-100">
                            <td class="py-4 px-4">${doctor.prenom}</td>
                            <td class="py-4 px-4">${doctor.nom}</td>
                            <td class="py-4 px-4">${doctor.email}</td>
                            <td class="py-4 px-4">${doctor.matricule}</td>
                            <td class="py-4 px-4">${doctor.title}</td>
                            <td class="py-4 px-4">${doctor.getSpecialite() != null ? doctor.getSpecialite().nom : 'N/A'}</td>
                            <td class="py-4 px-4">
                                <span class="${doctor.actif ? 'bg-teal-100 text-teal-800' : 'bg-red-100 text-red-800'} px-2 py-1 rounded-full text-sm">
                                        ${doctor.actif ? 'Actif' : 'Inactif'}
                                </span>
                            </td>
                            <td class="py-4 px-4 text-center">
                                <button onclick="openUpdateModal('doctor', ${doctor.id})" class="text-teal-600 hover:text-teal-800 font-medium mr-2">Modifier</button>
                                <a href="/admin/accounts?action=delete&type=DOCTOR&id=${doctor.id}" class="text-red-600 hover:text-red-800 font-medium" onclick="return confirm('Confirmer la suppression?')">Supprimer</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Staff Tab with improved table structure and consistent actions -->
        <div id="staff" class="tab-content">
            <div class="overflow-x-auto">
                <table class="w-full">
                    <thead>
                    <tr class="border-b-2 border-slate-200">
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Nom</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Email</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Rôle</th>
                        <th class="text-left py-4 px-4 font-bold text-slate-700">Status</th>
                        <th class="text-center py-4 px-4 font-bold text-slate-700">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${staff}" var="staffMember">
                        <tr class="row-hover border-b border-slate-100">
                            <td class="py-4 px-4">${staffMember.nom}</td>
                            <td class="py-4 px-4">${staffMember.email}</td>
                            <td class="py-4 px-4">Staff</td>
                            <td class="py-4 px-4">
                                <span class="${staffMember.actif ? 'bg-teal-100 text-teal-800' : 'bg-red-100 text-red-800'} px-2 py-1 rounded-full text-sm">${staffMember.actif ? 'Actif' : 'Inactif'}</span>
                            </td>
                            <td class="py-4 px-4 text-center">
                                <a href="${pageContext.request.contextPath}/admin/accounts?action=editRoleForm&type=STAFF&id=${staffMember.id}" class="text-teal-600 hover:text-teal-800 font-medium mr-2">Edit</a>
                                <a href="${pageContext.request.contextPath}/admin/accounts?action=toggleStatus&type=STAFF&id=${staffMember.id}" class="text-cyan-600 hover:text-cyan-800 font-medium mr-2">Toggle</a>
                                <a href="${pageContext.request.contextPath}/admin/accounts?action=delete&type=STAFF&id=${staffMember.id}" class="text-red-600 hover:text-red-800 font-medium" onclick="return confirm('Confirmer la suppression?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>

<!-- Added Update Modal for editing accounts -->
<div id="updateModal" class="modal">
    <div class="modal-content">
        <div class="p-6 border-b border-slate-200">
            <div class="flex items-center justify-between">
                <h3 class="text-2xl font-bold text-slate-900">Modifier le Compte</h3>
                <button onclick="closeModal('updateModal')" class="text-slate-400 hover:text-slate-600">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>
        <div class="p-6">
            <form id="updateForm" method="post" action="${pageContext.request.contextPath}/admin/accounts">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="type" id="updateType">
                <input type="hidden" name="id" id="updateId">

                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Nom</label>
                        <input type="text" name="nom" id="updateNom" class="w-full px-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-teal-500 focus:border-transparent" required>
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Email</label>
                        <input type="email" name="email" id="updateEmail" class="w-full px-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-teal-500 focus:border-transparent" required>
                    </div>

                    <div id="updateExtraFields"></div>
                </div>

                <div class="flex gap-3 mt-6">
                    <button type="submit" class="btn btn-primary flex-1">
                        Enregistrer les modifications
                    </button>
                    <button type="button" onclick="closeModal('updateModal')" class="btn btn-secondary">
                        Annuler
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Added Delete Confirmation Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content" style="max-width: 400px;">
        <div class="p-6">
            <div class="text-center mb-6">
                <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <svg class="w-8 h-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path>
                    </svg>
                </div>
                <h3 class="text-xl font-bold text-slate-900 mb-2">Confirmer la suppression</h3>
                <p class="text-slate-600">Êtes-vous sûr de vouloir supprimer ce compte ? Cette action est irréversible.</p>
            </div>

            <form id="deleteForm" method="post" action="${pageContext.request.contextPath}/admin/accounts">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="type" id="deleteType">
                <input type="hidden" name="id" id="deleteId">

                <div class="flex gap-3">
                    <button type="submit" class="btn btn-danger flex-1">
                        Oui, supprimer
                    </button>
                    <button type="button" onclick="closeModal('deleteModal')" class="btn btn-secondary flex-1">
                        Annuler
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function showTab(tabName) {
        document.querySelectorAll('.tab-content').forEach(tab => tab.classList.remove('active'));
        document.querySelectorAll('.tab').forEach(tab => tab.classList.remove('active'));
        document.getElementById(tabName).classList.add('active');
        event.target.classList.add('active');
    }

    function openUpdateModal(type, id) {
        const modal = document.getElementById('updateModal');
        document.getElementById('updateType').value = type.toUpperCase();
        document.getElementById('updateId').value = id;

        // You would typically fetch the current data via AJAX here
        // For now, this is a placeholder structure

        modal.classList.add('active');
    }

    function confirmDelete(type, id) {
        const modal = document.getElementById('deleteModal');
        document.getElementById('deleteType').value = type;
        document.getElementById('deleteId').value = id;
        modal.classList.add('active');
    }

    function closeModal(modalId) {
        document.getElementById(modalId).classList.remove('active');
    }

    // Close modal when clicking outside
    window.onclick = function(event) {
        if (event.target.classList.contains('modal')) {
            event.target.classList.remove('active');
        }
    }
</script>
</body>
</html>
