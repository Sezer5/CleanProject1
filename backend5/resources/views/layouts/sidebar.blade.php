<nav id="sidebar">
    <div class="p-4">
        <h4 class="text-white fw-bold"><i class="bi bi-cpu-fill me-2"></i>AdminPanel</h4>
    </div>
    <ul class="nav flex-column">
        <li class="nav-item"><a href="{{ route('admin.index') }}"
                class="nav-link {{ Route::is('admin.index') ? 'active' : '' }}"><i class="bi bi-house me-2"></i> Home</a>
        </li>
    </ul>
</nav>
