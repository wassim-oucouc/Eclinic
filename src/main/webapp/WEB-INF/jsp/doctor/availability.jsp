<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Disponibilités - Clinique Digital</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Inter', sans-serif; }
        .glass-effect {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }
        .premium-gradient {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
        }
        .premium-shadow {
            box-shadow: 0 4px 24px -4px rgba(15, 23, 42, 0.08), 0 2px 8px -2px rgba(15, 23, 42, 0.04);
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
        .row-hover:hover {
            background: rgba(240, 253, 250, 0.5);
            transform: translateX(4px);
        }
    </style>
</head>
<body class="min-h-screen bg-slate-50">

<!-- Sidebar Docteur -->
<aside class="fixed left-0 top-0 h-full w-72 glass-effect premium-shadow-lg z-50 border-r border-slate-200/60">
    <div class="p-6 border-b border-slate-200/60">
        <div class="flex items-center gap-3">
            <div class="w-14 h-14 premium-gradient rounded-2xl flex items-center justify-center premium-shadow">
                <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                </svg>
            </div>
            <div>
                <h2 class="font-bold text-slate-800 text-xl tracking-tight">Espace Docteur</h2>
                <p class="text-xs text-teal-600 font-medium">Clinique Digital</p>
            </div>
        </div>
    </div>

    <nav class="p-4">
        <div class="space-y-1">
            <a href="${pageContext.request.contextPath}/doctor/dashboard" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M13 5v6h6"></path>
                </svg>
                <span>Accueil</span>
            </a>

            <a href="${pageContext.request.contextPath}/doctor/availability" class="flex items-center gap-3 px-4 py-3 rounded-xl premium-gradient text-white premium-shadow font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                </svg>
                <span>Disponibilités</span>
            </a>

            <a href="${pageContext.request.contextPath}/doctor/appointments" class="flex items-center gap-3 px-4 py-3 rounded-xl text-slate-600 hover:bg-slate-100/60 hover:text-slate-900 transition-all font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                <span>Rendez-vous</span>
            </a>

            <a href="${pageContext.request.contextPath}/logout" class="flex items-center gap-3 px-4 py-3 rounded-xl text-red-600 hover:bg-red-50 transition-all font-medium mt-6">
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
        <h1 class="text-4xl font-bold text-slate-900 mb-2 tracking-tight">Disponibilités</h1>
        <p class="text-slate-600 font-medium">Définissez vos créneaux de disponibilité</p>
    </header>

    <!-- Formulaire -->
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 mb-8 animate-fade-in premium-shadow">
        <h2 class="text-2xl font-bold text-slate-900 mb-6 tracking-tight">Ajouter une Disponibilité</h2>
        <form method="post" action="${pageContext.request.contextPath}/doctor/availability?action=create">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Jour</label>
                    <select name="jour" class="w-full border border-slate-300 rounded-lg p-2" required>
                        <option value="Lundi">Lundi</option>
                        <option value="Mardi">Mardi</option>
                        <option value="Mercredi">Mercredi</option>
                        <option value="Jeudi">Jeudi</option>
                        <option value="Vendredi">Vendredi</option>
                        <option value="Samedi">Samedi</option>
                        <option value="Dimanche">Dimanche</option>
                    </select>
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Heure Début</label>
                    <input type="time" name="startTime" class="w-full border border-slate-300 rounded-lg p-2" required>
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Heure Fin</label>
                    <input type="time" name="endTime" class="w-full border border-slate-300 rounded-lg p-2" required>
                </div>
            </div>
            <div class="mt-6 text-right">
                <button type="submit" class="btn btn-primary">
                    <svg class="w-4 h-4 inline-block mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Enregistrer
                </button>
            </div>
        </form>
    </div>

    <!-- Liste des disponibilités -->
    <div class="glass-effect rounded-2xl border border-slate-200/60 p-6 animate-fade-in premium-shadow">
        <h2 class="text-2xl font-bold text-slate-900 mb-6 tracking-tight">Mes Disponibilités</h2>
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                <tr class="border-b-2 border-slate-200">
                    <th class="text-left py-4 px-4 font-bold text-slate-700">Jour</th>
                    <th class="text-left py-4 px-4 font-bold text-slate-700">Date</th>
                    <th class="text-left py-4 px-4 font-bold text-slate-700">Début</th>
                    <th class="text-left py-4 px-4 font-bold text-slate-700">Fin</th>
                    <th class="text-center py-4 px-4 font-bold text-slate-700">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${Availibilities}" var="slot">
                    <tr class="row-hover border-b border-slate-100">
                        <td class="py-4 px-4 text-slate-800 font-medium">${slot.jour}</td>
                        <td class="py-4 px-4 text-slate-600">${slot.heureDebut}</td>
                        <td class="py-4 px-4 text-slate-600">${slot.heureFin}</td>
                        <td class="py-4 px-4 text-center">
                            <a href="${pageContext.request.contextPath}/doctor/availability?action=edit&id=${slot.id}" class="text-teal-600 hover:text-teal-800 font-medium mr-3">Modifier</a>
                            <a href="${pageContext.request.contextPath}/doctor/availability?action=delete&id=${slot.id}" class="text-red-600 hover:text-red-800 font-medium" onclick="return confirm('Supprimer cette disponibilité ?')">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</main>

</body>
</html>
