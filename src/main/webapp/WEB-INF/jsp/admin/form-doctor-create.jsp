<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créer un Docteur - Clinique Digital</title>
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
        .animate-slide-up { animation: slideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1); }
        .animate-fade-in { animation: fadeIn 0.5s cubic-bezier(0.16, 1, 0.3, 1); }
        .animate-float { animation: float 3s ease-in-out infinite; }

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
            --teal-400: #2dd4bf;
            --teal-500: #14b8a6;
            --teal-600: #0d9488;
            --cyan-400: #22d3ee;
            --cyan-500: #06b6d4;
        }

        body {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 50%, #e2e8f0 100%);
        }

        .premium-gradient {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .premium-shadow {
            box-shadow: 0 4px 24px -4px rgba(15, 23, 42, 0.08), 0 2px 8px -2px rgba(15, 23, 42, 0.04);
        }

        .premium-shadow-lg {
            box-shadow: 0 20px 60px -12px rgba(15, 23, 42, 0.12), 0 8px 24px -8px rgba(15, 23, 42, 0.08);
        }

        .input-field {
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .input-field:focus {
            outline: none;
            border-color: #06b6d4;
            box-shadow: 0 0 0 3px rgba(6, 182, 212, 0.1);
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
    </style>
</head>
<body class="min-h-screen">

Sidebar (same as patient form)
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

Main Content
<main class="ml-72 p-8">
    <header class="mb-8 animate-slide-up">
        <div class="flex items-center justify-between">
            <div>
                <h1 class="text-4xl font-bold text-slate-900 mb-2 tracking-tight">Créer un Compte Docteur</h1>
                <p class="text-slate-600 font-medium">Remplissez les informations du nouveau docteur</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/accounts" class="px-6 py-3 bg-slate-100 text-slate-700 rounded-xl font-semibold hover:bg-slate-200 transition-all premium-shadow">
                <svg class="w-5 h-5 inline-block mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                </svg>
                Retour
            </a>
        </div>
    </header>

    Error Messages
    <c:if test="${not empty error}">
        <div class="bg-red-50 border-l-4 border-red-500 p-4 mb-6 rounded-r-lg animate-fade-in">
            <div class="flex items-center">
                <svg class="w-5 h-5 text-red-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
                <span class="text-red-800 font-medium">${error}</span>
            </div>
        </div>
    </c:if>

    Form
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-8 animate-fade-in premium-shadow-lg">
        <form action="${pageContext.request.contextPath}/admin/accounts" method="post">
            <input type="hidden" name="action" value="create">
            <input type="hidden" name="type" value="DOCTOR">

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                Prenom
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Prenom *</label>
                    <input type="text" name="prenom" required
                           class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium"
                           placeholder="Ex: Dr. Marie Martin">
                </div>

                Nom
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Nom *</label>
                    <input type="text" name="nom" required
                           class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium"
                           placeholder="Ex: Dr. Marie Martin">
                </div>

                Email
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Email *</label>
                    <input type="email" name="email" required
                           class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium"
                           placeholder="docteur@clinique.com">
                </div>

                Mot de passe
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Mot de passe *</label>
                    <input type="password" name="motDePasse" required
                           class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium"
                           placeholder="••••••••">
                </div>

                Matricule
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Matricule *</label>
                    <input type="text" name="matricule" required
                           class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium"
                           placeholder="Ex: DOC2024001">
                </div>

                Titre
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Titre *</label>
                    <select name="titre" required
                            class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium">
                        <option value="">Sélectionner...</option>
                        <option value="Dr">Dr</option>
                        <option value="Pr">Pr</option>
                        <option value="Dr. Spécialiste">Dr. Spécialiste</option>
                    </select>
                </div>

                Spécialité
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Spécialité *</label>
                    <select name="specialiteId" required
                            class="w-full px-4 py-3 rounded-xl border border-slate-300 input-field bg-white text-slate-900 font-medium">
                        <option value="" disabled selected>Sélectionner...</option>
                        <c:forEach items="${specialities}" var="specialite">
                            <option value="${specialite.id}">${specialite.nom}</option>
                        </c:forEach>
                    </select>
                </div>

                Buttons
                <div class="flex gap-4 mt-8 pt-6 border-t border-slate-200">
                    <button type="submit"
                            class="flex-1 px-6 py-3 premium-gradient text-white rounded-xl font-semibold hover:opacity-90 transition-all premium-shadow">
                        <svg class="w-5 h-5 inline-block mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                        </svg>
                        Créer le Docteur
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/accounts"
                       class="px-6 py-3 bg-slate-100 text-slate-700 rounded-xl font-semibold hover:bg-slate-200 transition-all text-center">
                        Annuler
                    </a>
                </div>
        </form>
    </div>
</main>

</body>
</html>
