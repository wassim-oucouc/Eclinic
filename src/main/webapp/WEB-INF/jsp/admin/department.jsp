<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Départements - Clinique Digital</title>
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

        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(15, 23, 42, 0.4);
            z-index: 1000;
            backdrop-filter: blur(8px);
        }

        .modal.active {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .row-hover {
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .row-hover:hover {
            background: linear-gradient(90deg, rgba(240, 253, 250, 0.5) 0%, rgba(236, 254, 255, 0.5) 100%);
            transform: translateX(4px);
        }

        .line-clamp-2 {
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .premium-shadow {
            box-shadow: 0 4px 24px -4px rgba(15, 23, 42, 0.08), 0 2px 8px -2px rgba(15, 23, 42, 0.04);
        }

        .premium-shadow-lg {
            box-shadow: 0 20px 60px -12px rgba(15, 23, 42, 0.12), 0 8px 24px -8px rgba(15, 23, 42, 0.08);
        }
    </style>
</head>
<body class="min-h-screen">

Sidebar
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

            <a href="/admin/accounts" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                </svg>
                <span>Utilisateurs</span>
            </a>

            <a href="/admin/department" class="flex items-center gap-3 px-4 py-3 rounded-xl premium-gradient text-white premium-shadow font-medium">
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

Main Content
<main class="ml-72 p-8">
    Header
    <header class="mb-8 animate-slide-up">
        <div class="flex items-center justify-between">
            <div>
                <h1 class="text-4xl font-bold text-slate-900 mb-2 tracking-tight">Gestion des Départements</h1>
                <p class="text-slate-600 font-medium">Créez, modifiez et gérez tous les départements de la clinique</p>
            </div>
            <button onclick="openModalAdd()" class="px-6 py-3 premium-gradient text-white rounded-2xl font-semibold hover:shadow-xl transition-all flex items-center gap-2 premium-shadow">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                </svg>
                Nouveau Département
            </button>
        </div>
    </header>

    Stats Cards
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8 animate-fade-in">
        <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 card-hover premium-shadow">
            <div class="flex items-center justify-between mb-4">
                <div class="w-12 h-12 bg-gradient-to-br from-teal-50 to-cyan-50 rounded-xl flex items-center justify-center">
                    <svg class="w-6 h-6 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                    </svg>
                </div>
                <span class="text-xs font-semibold text-teal-700 bg-teal-50 px-3 py-1 rounded-full">Total</span>
            </div>
            <h3 class="text-slate-500 text-sm font-medium mb-1">Départements</h3>
            <p class="text-3xl font-bold text-slate-900">8</p>
        </div>

        <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 card-hover premium-shadow">
            <div class="flex items-center justify-between mb-4">
                <div class="w-12 h-12 bg-gradient-to-br from-cyan-50 to-teal-50 rounded-xl flex items-center justify-center">
                    <svg class="w-6 h-6 text-cyan-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                    </svg>
                </div>
                <span class="text-xs font-semibold text-cyan-700 bg-cyan-50 px-3 py-1 rounded-full">Actifs</span>
            </div>
            <h3 class="text-slate-500 text-sm font-medium mb-1">Total Médecins</h3>
            <p class="text-3xl font-bold text-slate-900">45</p>
        </div>

        <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 card-hover premium-shadow">
            <div class="flex items-center justify-between mb-4">
                <div class="w-12 h-12 bg-gradient-to-br from-teal-50 to-cyan-50 rounded-xl flex items-center justify-center">
                    <svg class="w-6 h-6 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                    </svg>
                </div>
                <span class="text-xs font-semibold text-teal-700 bg-teal-50 px-3 py-1 rounded-full">Lits</span>
            </div>
            <h3 class="text-slate-500 text-sm font-medium mb-1">Capacité Totale</h3>
            <p class="text-3xl font-bold text-slate-900">156</p>
        </div>

        <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 card-hover premium-shadow">
            <div class="flex items-center justify-between mb-4">
                <div class="w-12 h-12 bg-gradient-to-br from-cyan-50 to-teal-50 rounded-xl flex items-center justify-center">
                    <svg class="w-6 h-6 text-cyan-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
                    </svg>
                </div>
                <span class="text-xs font-semibold text-cyan-700 bg-cyan-50 px-3 py-1 rounded-full">Normal</span>
            </div>
            <h3 class="text-slate-500 text-sm font-medium mb-1">Taux Occupation</h3>
            <p class="text-3xl font-bold text-slate-900">78%</p>
        </div>
    </div>

    Search and Filter
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 mb-8 animate-fade-in premium-shadow">
        <div class="flex items-center justify-between gap-4">
            <div class="flex-1">
                <input type="text" placeholder="Rechercher un département..." class="w-full px-4 py-3 rounded-xl border border-slate-200 bg-white/50 focus:border-teal-400 focus:ring-4 focus:ring-teal-50 outline-none transition-all font-medium text-slate-700 placeholder:text-slate-400">
            </div>
            <select class="px-4 py-3 rounded-xl border border-slate-200 bg-white/50 focus:border-teal-400 focus:ring-4 focus:ring-teal-50 outline-none font-medium text-slate-700">
                <option value="">Tous les statuts</option>
                <option>Actifs</option>
                <option>Inactifs</option>
            </select>
            <select class="px-4 py-3 rounded-xl border border-slate-200 bg-white/50 focus:border-teal-400 focus:ring-4 focus:ring-teal-50 outline-none font-medium text-slate-700">
                <option value="">Trier par</option>
                <option>Nom A-Z</option>
                <option>Nom Z-A</option>
                <option>Plus récent</option>
                <option>Plus ancien</option>
            </select>
        </div>
    </div>

    Departments List Table
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 mb-8 animate-fade-in premium-shadow">
        <div class="flex items-center justify-between mb-6">
            <h2 class="text-2xl font-bold text-slate-900 tracking-tight">Liste des Départements</h2>
            <div class="text-sm text-slate-600 font-medium">
                <span class="font-bold text-teal-600">8</span> départements au total
            </div>
        </div>

        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                <tr class="border-b-2 border-slate-200">
                    <th class="text-left py-4 px-4 font-semibold text-slate-700">Nom du Département</th>
                    <th class="text-left py-4 px-4 font-semibold text-slate-700">Description</th>
                    <th class="text-center py-4 px-4 font-semibold text-slate-700">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${departements}" var="departement">
                    <tr class="border-b border-slate-100 row-hover">
                        <td class="py-4 px-4">
                            <div class="flex items-center gap-3">
                                <div class="w-10 h-10 bg-gradient-to-br from-teal-50 to-cyan-50 rounded-xl flex items-center justify-center">
                                    <svg class="w-5 h-5 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                                    </svg>
                                </div>
                                <div>
                                    <p class="font-semibold text-slate-900">${departement.nom}</p>
                                    <p class="text-xs text-teal-600 font-medium">Département</p>
                                </div>
                            </div>
                        </td>
                        <td class="py-4 px-4 text-slate-600 max-w-md font-medium">
                            <p class="line-clamp-2">${departement.description}</p>
                        </td>
                        <td class="py-4 px-4">
                            <div class="flex items-center justify-center gap-2">
                                <button onclick="openModalDetails('${departement.id}','${departement.nom}','${departement.description}')" class="p-2 hover:bg-teal-50 rounded-xl transition-all" title="Voir détails">
                                    <svg class="w-5 h-5 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                                    </svg>
                                </button>
                                <button onclick="openModalEdit('${departement.id}','${departement.nom}','${departement.description}')" class="p-2 hover:bg-cyan-50 rounded-xl transition-all" title="Modifier">
                                    <svg class="w-5 h-5 text-cyan-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                                    </svg>
                                </button>
                                <form method="post" id="form-${departement.id}" action="${pageContext.request.contextPath}/admin?action=DeleteDepartment" class="inline" onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer ce département ?');">
                                    <input type="hidden" id="departmentIdDelete" name="departmentIdDelete" value="${departement.id}">
                                    <button type="submit" class="p-2 hover:bg-red-50 rounded-xl transition-all" title="Supprimer">
                                        <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                                        </svg>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</main>

Modal Ajouter Département
<div id="modalAdd" class="modal">
    <div class="glass-effect rounded-3xl premium-shadow-lg max-w-2xl w-full mx-4 animate-scale-in border border-slate-200/60">
        <div class="premium-gradient rounded-t-3xl p-6">
            <div class="flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center backdrop-blur-sm">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                        </svg>
                    </div>
                    <h3 class="text-2xl font-bold text-white tracking-tight">Nouveau Département</h3>
                </div>
                <button onclick="closeModalAdd()" class="text-white hover:bg-white/20 p-2 rounded-xl transition-all">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/admin?action=AddDepartment" class="p-8">
            <div class="space-y-6">
                <div>
                    <label class="block text-sm font-bold text-slate-700 mb-2">Nom du Département *</label>
                    <input type="text" name="departmentName" required class="w-full px-4 py-3 rounded-xl border-2 border-slate-200 bg-white/50 focus:border-teal-400 focus:ring-4 focus:ring-teal-50 outline-none transition-all font-medium text-slate-900 placeholder:text-slate-400" placeholder="Ex: Cardiologie">
                </div>

                <div>
                    <label class="block text-sm font-bold text-slate-700 mb-2">Description *</label>
                    <textarea name="departmentDescription" required rows="4" class="w-full px-4 py-3 rounded-xl border-2 border-slate-200 bg-white/50 focus:border-teal-400 focus:ring-4 focus:ring-teal-50 outline-none transition-all resize-none font-medium text-slate-900 placeholder:text-slate-400" placeholder="Décrivez le département..."></textarea>
                </div>
            </div>

            <div class="flex gap-4 mt-8">
                <button type="button" onclick="closeModalAdd()" class="flex-1 px-6 py-3 border-2 border-slate-300 text-slate-700 rounded-xl font-bold hover:bg-slate-50 transition-all">
                    Annuler
                </button>
                <button type="submit" class="flex-1 px-6 py-3 premium-gradient text-white rounded-xl font-bold hover:shadow-xl transition-all premium-shadow">
                    Créer le Département
                </button>
            </div>
        </form>
    </div>
</div>

Modal Modifier Département
<div id="modalEdit" class="modal">
    <div class="glass-effect rounded-3xl premium-shadow-lg max-w-2xl w-full mx-4 animate-scale-in border border-slate-200/60">
        <div class="premium-gradient-soft rounded-t-3xl p-6">
            <div class="flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center backdrop-blur-sm">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                        </svg>
                    </div>
                    <h3 class="text-2xl font-bold text-white tracking-tight">Modifier le Département</h3>
                </div>
                <button onclick="closeModalEdit()" class="text-white hover:bg-white/20 p-2 rounded-xl transition-all">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/admin?action=EditDepartment" class="p-8">
            <input type="hidden" id="departmentIdEdit" name="departmentIdEdit">

            <div class="space-y-6">
                <div>
                    <label class="block text-sm font-bold text-slate-700 mb-2">Nom du Département *</label>
                    <input type="text" id="departmentNameEdit" name="departmentNameEdit" required class="w-full px-4 py-3 rounded-xl border-2 border-slate-200 bg-white/50 focus:border-cyan-400 focus:ring-4 focus:ring-cyan-50 outline-none transition-all font-medium text-slate-900">
                </div>

                <div>
                    <label class="block text-sm font-bold text-slate-700 mb-2">Description *</label>
                    <textarea id="departmentDescriptionEdit" name="departmentDescriptionEdit" required rows="4" class="w-full px-4 py-3 rounded-xl border-2 border-slate-200 bg-white/50 focus:border-cyan-400 focus:ring-4 focus:ring-cyan-50 outline-none transition-all resize-none font-medium text-slate-900"></textarea>
                </div>
            </div>

            <div class="flex gap-4 mt-8">
                <button type="button" onclick="closeModalEdit()" class="flex-1 px-6 py-3 border-2 border-slate-300 text-slate-700 rounded-xl font-bold hover:bg-slate-50 transition-all">
                    Annuler
                </button>
                <button type="submit" class="flex-1 px-6 py-3 premium-gradient-soft text-white rounded-xl font-bold hover:shadow-xl transition-all premium-shadow">
                    Enregistrer les Modifications
                </button>
            </div>
        </form>
    </div>
</div>

Modal Détails Département
<div id="modalDetails" class="modal">
    <div class="glass-effect rounded-3xl premium-shadow-lg max-w-3xl w-full mx-4 animate-scale-in border border-slate-200/60">
        <div class="premium-gradient rounded-t-3xl p-6">
            <div class="flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center backdrop-blur-sm">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                        </svg>
                    </div>
                    <h3 class="text-2xl font-bold text-white tracking-tight">Détails du Département</h3>
                </div>
                <button onclick="closeModalDetails()" class="text-white hover:bg-white/20 p-2 rounded-xl transition-all">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>

        <div class="p-8">
            <div class="space-y-6">
                <div class="bg-gradient-to-br from-teal-50 to-cyan-50 rounded-2xl p-6 border border-teal-100">
                    <div class="flex items-center gap-4 mb-4">
                        <div class="w-16 h-16 premium-gradient rounded-2xl flex items-center justify-center premium-shadow">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                            </svg>
                        </div>
                        <div>
                            <h4 class="text-2xl font-bold text-slate-900 tracking-tight" id="detailsName"></h4>
                            <p class="text-teal-600 font-semibold">Département de la Clinique</p>
                        </div>
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-bold text-slate-700 mb-3">Description Complète</label>
                    <div class="bg-slate-50 rounded-xl p-6 border-2 border-slate-200">
                        <p class="text-slate-700 leading-relaxed font-medium" id="detailsDescription"></p>
                    </div>
                </div>

                <div class="grid grid-cols-3 gap-4">
                    <div class="bg-gradient-to-br from-teal-50 to-cyan-50 rounded-xl p-4 border-2 border-teal-100">
                        <div class="flex items-center gap-3 mb-2">
                            <svg class="w-5 h-5 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                            </svg>
                            <span class="text-sm font-bold text-slate-700">Médecins</span>
                        </div>
                        <p class="text-2xl font-bold text-teal-600">12</p>
                    </div>

                    <div class="bg-gradient-to-br from-cyan-50 to-teal-50 rounded-xl p-4 border-2 border-cyan-100">
                        <div class="flex items-center gap-3 mb-2">
                            <svg class="w-5 h-5 text-cyan-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                            </svg>
                            <span class="text-sm font-bold text-slate-700">Lits</span>
                        </div>
                        <p class="text-2xl font-bold text-cyan-600">24</p>
                    </div>

                    <div class="bg-gradient-to-br from-teal-50 to-cyan-50 rounded-xl p-4 border-2 border-teal-100">
                        <div class="flex items-center gap-3 mb-2">
                            <svg class="w-5 h-5 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                            </svg>
                            <span class="text-sm font-bold text-slate-700">Patients</span>
                        </div>
                        <p class="text-2xl font-bold text-teal-600">18</p>
                    </div>
                </div>
            </div>

            <div class="mt-8">
                <button onclick="closeModalDetails()" class="w-full px-6 py-3 premium-gradient text-white rounded-xl font-bold hover:shadow-xl transition-all premium-shadow">
                    Fermer
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    // Modal Add Functions
    function openModalAdd() {
        document.getElementById('modalAdd').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeModalAdd() {
        document.getElementById('modalAdd').classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    // Modal Edit Functions
    function openModalEdit(id, name, description) {
        document.getElementById('departmentIdEdit').value = id;
        document.getElementById('departmentNameEdit').value = name;
        document.getElementById('departmentDescriptionEdit').value = description;
        document.getElementById('modalEdit').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeModalEdit() {
        document.getElementById('modalEdit').classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    // Modal Details Functions
    function openModalDetails(id, name, description) {
        document.getElementById('detailsName').textContent = name;
        document.getElementById('detailsDescription').textContent = description;
        document.getElementById('modalDetails').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeModalDetails() {
        document.getElementById('modalDetails').classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    // Close modals on outside click
    window.onclick = function(event) {
        const modals = ['modalAdd', 'modalEdit', 'modalDetails'];
        modals.forEach(modalId => {
            const modal = document.getElementById(modalId);
            if (event.target === modal) {
                modal.classList.remove('active');
                document.body.style.overflow = 'auto';
            }
        });
    }

    // Close modals on ESC key
    document.addEventListener('keydown', function(event) {
        if (event.key === 'Escape') {
            closeModalAdd();
            closeModalEdit();
            closeModalDetails();
        }
    });
</script>

</body>
</html>
