<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Disponibilités - Clinique Digital</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, #f0fdfa 0%, #e0f2fe 100%);
            min-height: 100vh;
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.9);
        }

        .premium-gradient {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
        }

        .premium-shadow {
            box-shadow: 0 8px 32px -8px rgba(15, 23, 42, 0.12), 0 4px 16px -4px rgba(15, 23, 42, 0.08);
        }

        .btn {
            padding: 0.75rem 1.5rem;
            border-radius: 0.75rem;
            font-weight: 600;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            cursor: pointer;
            border: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
            color: white;
            box-shadow: 0 4px 16px rgba(6, 182, 212, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(6, 182, 212, 0.4);
        }

        .btn-secondary {
            background: white;
            color: #0f172a;
            border: 2px solid #e2e8f0;
        }

        .btn-secondary:hover {
            background: #f8fafc;
            border-color: #cbd5e1;
        }

        /* Modal Styles */
        .modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.6);
            backdrop-filter: blur(8px);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 1000;
            animation: fadeIn 0.3s ease;
        }

        .modal-overlay.active {
            display: flex;
        }

        .modal-content {
            background: white;
            border-radius: 1.5rem;
            width: 90%;
            max-width: 600px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 60px rgba(15, 23, 42, 0.3);
            animation: slideUp 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px) scale(0.95);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .card-hover {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .card-hover:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(15, 23, 42, 0.15);
        }

        .input-modern {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 0.75rem;
            font-size: 0.95rem;
            transition: all 0.2s;
            background: white;
        }

        .input-modern:focus {
            outline: none;
            border-color: #06b6d4;
            box-shadow: 0 0 0 3px rgba(6, 182, 212, 0.1);
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.875rem 1rem;
            border-radius: 0.75rem;
            font-weight: 500;
            transition: all 0.2s;
            color: #64748b;
        }

        .sidebar-link:hover {
            background: rgba(13, 148, 136, 0.08);
            color: #0d9488;
        }

        .sidebar-link.active {
            background: linear-gradient(135deg, #0d9488 0%, #06b6d4 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(6, 182, 212, 0.3);
        }

        .badge-day {
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .time-badge {
            display: flex;
            flex-direction: column;
            padding: 1rem;
            border-radius: 0.75rem;
            transition: all 0.2s;
        }

        .animate-fade-in {
            animation: fadeIn 0.5s ease;
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<aside class="fixed left-0 top-0 h-full w-72 glass-effect premium-shadow z-50">
    <div class="p-6 border-b border-slate-200/60">
        <div class="flex items-center gap-3">
            <div class="w-14 h-14 premium-gradient rounded-2xl flex items-center justify-center premium-shadow">
                <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                </svg>
            </div>
            <div>
                <h2 class="font-bold text-slate-800 text-xl">Espace Docteur</h2>
                <p class="text-xs text-teal-600 font-medium">Clinique Digital</p>
            </div>
        </div>
    </div>

    <nav class="p-4">
        <div class="space-y-1">
            <a href="${pageContext.request.contextPath}/doctor/dashboard" class="sidebar-link">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                </svg>
                <span>Accueil</span>
            </a>

            <a href="${pageContext.request.contextPath}/doctor/availability" class="sidebar-link active">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                </svg>
                <span>Disponibilités</span>
            </a>

            <a href="${pageContext.request.contextPath}/doctor/appointments" class="sidebar-link">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"></path>
                </svg>
                <span>Rendez-vous</span>
            </a>

            <div class="pt-6 mt-6 border-t border-slate-200">
                <a href="${pageContext.request.contextPath}/logout" class="sidebar-link text-red-600 hover:bg-red-50">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"></path>
                    </svg>
                    <span>Déconnexion</span>
                </a>
            </div>
        </div>
    </nav>
</aside>

<!-- Main Content -->
<main class="ml-72 p-8">
    <!-- Header -->
    <header class="mb-8 animate-fade-in">
        <div class="flex items-center justify-between">
            <div>
                <h1 class="text-4xl font-bold text-slate-900 mb-2">Disponibilités</h1>
                <p class="text-slate-600">Gérez vos créneaux de consultation hebdomadaires</p>
            </div>
            <div class="flex items-center gap-2 bg-white px-5 py-3 rounded-xl premium-shadow">
                <svg class="w-5 h-5 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
                <span class="text-sm font-semibold text-slate-700">Planning Actif</span>
            </div>
        </div>
    </header>

    <!-- Add Form -->
    <div class="glass-effect rounded-2xl p-8 mb-8 premium-shadow animate-fade-in">
        <div class="flex items-center gap-3 mb-6">
            <div class="w-10 h-10 premium-gradient rounded-lg flex items-center justify-center">
                <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                </svg>
            </div>
            <h2 class="text-2xl font-bold text-slate-900">Ajouter une disponibilité</h2>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/doctor/availability?action=create">
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Jour de la semaine</label>
                    <select name="jour" class="input-modern" required>
                        <option value="">Sélectionner un jour</option>
                        <option value="LUNDI">Lundi</option>
                        <option value="MARDI">Mardi</option>
                        <option value="MERCREDI">Mercredi</option>
                        <option value="JEUDI">Jeudi</option>
                        <option value="VENDREDI">Vendredi</option>
                        <option value="SAMEDI">Samedi</option>
                        <option value="DIMANCHE">Dimanche</option>
                    </select>
                </div>
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Heure de début</label>
                    <input type="time" name="startTime" class="input-modern" required>
                </div>
                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Heure de fin</label>
                    <input type="time" name="endTime" class="input-modern" required>
                </div>
            </div>
            <div class="mt-6 flex justify-end">
                <button type="submit" class="btn btn-primary">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Enregistrer la disponibilité
                </button>
            </div>
        </form>
    </div>

    <!-- Availability Cards -->
    <div class="glass-effect rounded-2xl p-8 premium-shadow animate-fade-in">
        <div class="mb-6">
            <h2 class="text-2xl font-bold text-slate-900">Mes créneaux horaires</h2>
            <p class="text-sm text-slate-500 mt-1">Consultez et modifiez vos disponibilités hebdomadaires</p>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 xl:grid-cols-3 gap-5">
            <c:forEach items="${Availibilities}" var="slot">
                <div class="group relative bg-gradient-to-br from-white to-slate-50 rounded-2xl p-6 border border-slate-200/60 hover:border-teal-300 hover:shadow-xl transition-all duration-300 hover:-translate-y-1">
                    <!-- Badge Jour -->
                    <div class="absolute -top-3 left-6">
                        <span class="inline-block px-4 py-1.5 rounded-full text-xs font-bold text-white premium-gradient shadow-lg">
                                ${slot.jour}
                        </span>
                    </div>

                    <!-- Contenu Principal -->
                    <div class="mt-4 space-y-4">
                        <!-- Horaires -->
                        <div class="flex items-center gap-4">
                            <div class="flex-1 bg-teal-50/50 rounded-xl p-4 border border-teal-100">
                                <div class="flex items-center gap-2 mb-1">
                                    <svg class="w-4 h-4 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                    </svg>
                                    <span class="text-xs font-medium text-slate-500">Début</span>
                                </div>
                                <p class="text-lg font-bold text-slate-900">${slot.heureDebut}</p>
                            </div>

                            <div class="flex items-center justify-center">
                                <svg class="w-5 h-5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6"></path>
                                </svg>
                            </div>

                            <div class="flex-1 bg-cyan-50/50 rounded-xl p-4 border border-cyan-100">
                                <div class="flex items-center gap-2 mb-1">
                                    <svg class="w-4 h-4 text-cyan-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                    </svg>
                                    <span class="text-xs font-medium text-slate-500">Fin</span>
                                </div>
                                <p class="text-lg font-bold text-slate-900">${slot.heureFin}</p>
                            </div>
                        </div>

                        <!-- Actions -->
                        <div class="flex items-center gap-2 pt-2">
                            <button onclick="openEditModal('${slot.id}', '${slot.jour}', '${slot.heureDebut}', '${slot.heureFin}')"
                                    class="flex-1 flex items-center justify-center gap-2 px-4 py-2.5 bg-white border-2 border-teal-200 rounded-xl text-teal-700 hover:bg-teal-50 hover:border-teal-400 transition-all font-semibold text-sm group">
                                <svg class="w-4 h-4 group-hover:rotate-12 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                                </svg>
                                Modifier
                            </button>

                            <a href="${pageContext.request.contextPath}/doctor/availability?action=delete&id=${slot.id}"
                               onclick="return confirm('Supprimer cette disponibilité ?')"
                               class="flex items-center justify-center w-12 h-12 bg-white border-2 border-red-200 rounded-xl text-red-600 hover:bg-red-50 hover:border-red-400 transition-all group">
                                <svg class="w-5 h-5 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                                </svg>
                            </a>
                        </div>
                    </div>

                    <!-- Effet de hover subtil -->
                    <div class="absolute inset-0 bg-gradient-to-br from-teal-500/5 to-cyan-500/5 rounded-2xl opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none"></div>
                </div>
            </c:forEach>
        </div>

        <!-- Empty State -->
        <c:if test="${empty Availibilities}">
            <div class="text-center py-20">
                <div class="inline-flex items-center justify-center w-24 h-24 rounded-full bg-gradient-to-br from-teal-50 to-cyan-50 mb-6">
                    <svg class="w-12 h-12 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                    </svg>
                </div>
                <h3 class="text-2xl font-bold text-slate-900 mb-2">Aucune disponibilité définie</h3>
                <p class="text-slate-500">Commencez par ajouter vos premiers créneaux horaires</p>
            </div>
        </c:if>
    </div>
</main>

<!-- Edit Modal -->
<div id="editModal" class="modal-overlay">
    <div class="modal-content">
        <!-- Modal Header -->
        <div class="p-6 border-b border-slate-200">
            <div class="flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 premium-gradient rounded-lg flex items-center justify-center">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                        </svg>
                    </div>
                    <h3 class="text-2xl font-bold text-slate-900">Modifier la disponibilité</h3>
                </div>
                <button onclick="closeEditModal()" class="w-10 h-10 flex items-center justify-center rounded-lg hover:bg-slate-100 transition-colors">
                    <svg class="w-6 h-6 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>

        <!-- Modal Body -->
        <form id="editForm" method="post" action="${pageContext.request.contextPath}/doctor/availability?action=updateAvailability">
            <div class="p-6 space-y-6">
                <input type="hidden" id="edit_id" name="id">

                <div>
                    <label class="block text-sm font-semibold text-slate-700 mb-2">Jour de la semaine</label>
                    <select id="edit_jour" name="jour" class="input-modern" required>
                        <option value="LUNDI">Lundi</option>
                        <option value="MARDI">Mardi</option>
                        <option value="MERCREDI">Mercredi</option>
                        <option value="JEUDI">Jeudi</option>
                        <option value="VENDREDI">Vendredi</option>
                        <option value="SAMEDI">Samedi</option>
                        <option value="DIMANCHE">Dimanche</option>
                    </select>
                </div>

                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Heure de début</label>
                        <input type="time" id="edit_startTime" name="startTime" class="input-modern" required>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Heure de fin</label>
                        <input type="time" id="edit_endTime" name="endTime" class="input-modern" required>
                    </div>
                </div>
            </div>

            <!-- Modal Footer -->
            <div class="p-6 border-t border-slate-200 bg-slate-50 flex gap-3 justify-end">
                <button type="button" onclick="closeEditModal()" class="btn btn-secondary">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                    Annuler
                </button>
                <button type="submit" class="btn btn-primary">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Enregistrer les modifications
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    function openEditModal(id, jour, startTime, endTime) {
        document.getElementById('edit_id').value = id;
        document.getElementById('edit_jour').value = jour;
        document.getElementById('edit_startTime').value = startTime;
        document.getElementById('edit_endTime').value = endTime;
        document.getElementById('editModal').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeEditModal() {
        document.getElementById('editModal').classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    document.getElementById('editModal').addEventListener('click', function(e) {
        if (e.target === this) {
            closeEditModal();
        }
    });

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && document.getElementById('editModal').classList.contains('active')) {
            closeEditModal();
        }
    });
</script>

</body>
</html>