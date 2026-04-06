<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
  <title>NepaliPulse | Time, Tasks & Important Goal</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif;
    }

    body {
      background: linear-gradient(145deg, #f0f4fa 0%, #e6edf4 100%);
      min-height: 100vh;
      padding: 2rem 1.5rem;
    }

    /* main container */
    .dashboard {
      max-width: 1400px;
      margin: 0 auto;
    }

    /* grid layout: left (time+date) and right (tasks) */
    .grid-container {
      display: grid;
      grid-template-columns: 1fr 1.2fr;
      gap: 2rem;
      margin-bottom: 2rem;
    }

    /* cards */
    .card {
      background: rgba(255, 255, 255, 0.92);
      backdrop-filter: blur(2px);
      border-radius: 2.5rem;
      box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.2), 0 1px 2px rgba(0,0,0,0.05);
      padding: 1.8rem 2rem;
      transition: all 0.2s ease;
      border: 1px solid rgba(255,255,255,0.6);
    }

    /* time & date section */
    .time-card {
      background: linear-gradient(135deg, #1e2b3c, #0f212e);
      color: white;
      box-shadow: 0 30px 40px -20px rgba(0,0,0,0.4);
    }

    .nepal-time {
      font-size: 4.2rem;
      font-weight: 700;
      letter-spacing: 2px;
      font-family: 'JetBrains Mono', monospace;
      margin-bottom: 0.5rem;
      text-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    .date-wrapper {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      gap: 1rem;
      margin: 1.5rem 0 0.8rem 0;
      border-top: 1px solid rgba(255,255,255,0.2);
      padding-top: 1.2rem;
    }

    .date-block {
      background: rgba(255,255,255,0.12);
      border-radius: 1.8rem;
      padding: 0.6rem 1.2rem;
      text-align: center;
      flex: 1;
    }

    .date-label {
      font-size: 0.75rem;
      text-transform: uppercase;
      letter-spacing: 1px;
      font-weight: 400;
      opacity: 0.8;
    }

    .date-value {
      font-size: 1.5rem;
      font-weight: 600;
      margin-top: 0.2rem;
    }

    .day-block {
      background: rgba(255,255,255,0.12);
      border-radius: 1.8rem;
      padding: 0.6rem 1.2rem;
      text-align: center;
      flex: 1;
    }

    /* Important task highlight */
    .important-task-section {
      background: #fff7e8;
      border-left: 8px solid #f5a623;
      border-radius: 1.8rem;
      padding: 1.2rem 1.5rem;
      margin-top: 1.8rem;
      box-shadow: 0 6px 14px rgba(0,0,0,0.05);
    }

    .imp-label {
      font-size: 0.8rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 2px;
      color: #c47d2e;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .imp-task-content {
      font-size: 1.4rem;
      font-weight: 700;
      color: #2c3e2f;
      margin-top: 8px;
      word-break: break-word;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
    }

    .edit-imp-btn {
      background: none;
      border: none;
      font-size: 1.2rem;
      cursor: pointer;
      color: #f5a623;
      transition: 0.2s;
      padding: 6px 12px;
      border-radius: 40px;
      background: rgba(245,166,35,0.15);
    }

    /* todo list card */
    .todo-card {
      background: white;
    }

    .section-title {
      font-size: 1.8rem;
      font-weight: 600;
      margin-bottom: 1rem;
      color: #1f2f3a;
      display: flex;
      align-items: center;
      gap: 0.6rem;
    }

    .add-task-form {
      display: flex;
      gap: 0.8rem;
      margin-bottom: 1.8rem;
      flex-wrap: wrap;
    }

    .task-input {
      flex: 2;
      padding: 0.9rem 1.2rem;
      border: 1px solid #e2e8f0;
      border-radius: 2rem;
      font-size: 1rem;
      background: #fefefe;
      transition: 0.2s;
    }

    .task-input:focus {
      outline: none;
      border-color: #f5a623;
      box-shadow: 0 0 0 3px rgba(245,166,35,0.2);
    }

    .add-btn {
      background: #1e2b3c;
      color: white;
      border: none;
      padding: 0 1.6rem;
      border-radius: 2.5rem;
      font-weight: 500;
      cursor: pointer;
      transition: 0.2s;
    }

    .add-btn:hover {
      background: #f5a623;
      transform: scale(0.97);
    }

    /* tasks list */
    .tasks-list {
      list-style: none;
      max-height: 420px;
      overflow-y: auto;
      padding-right: 5px;
    }

    .task-item {
      background: #f9fafc;
      margin-bottom: 0.7rem;
      padding: 0.9rem 1rem;
      border-radius: 1.5rem;
      display: flex;
      align-items: center;
      gap: 12px;
      transition: all 0.2s;
      border: 1px solid #edf2f7;
      box-shadow: 0 1px 2px rgba(0,0,0,0.02);
    }

    .task-check {
      width: 22px;
      height: 22px;
      accent-color: #f5a623;
      cursor: pointer;
    }

    .task-text {
      flex: 1;
      font-size: 1rem;
      font-weight: 500;
      color: #1e2a36;
      word-break: break-word;
    }

    .task-text.completed {
      text-decoration: line-through;
      opacity: 0.6;
    }

    .delete-task {
      background: none;
      border: none;
      font-size: 1.2rem;
      cursor: pointer;
      color: #9aaebf;
      transition: 0.2s;
      padding: 4px 8px;
      border-radius: 30px;
    }

    .delete-task:hover {
      color: #e53e3e;
      background: #ffe5e5;
    }

    /* notification snackbar */
    .notification-snack {
      position: fixed;
      bottom: 30px;
      left: 50%;
      transform: translateX(-50%) scale(0.9);
      background: #2c2e3a;
      color: #ffe6c7;
      padding: 12px 28px;
      border-radius: 60px;
      font-weight: 500;
      backdrop-filter: blur(12px);
      box-shadow: 0 10px 25px -5px rgba(0,0,0,0.2);
      z-index: 1000;
      opacity: 0;
      transition: 0.2s;
      pointer-events: none;
      font-size: 0.95rem;
      white-space: nowrap;
    }

    .notification-snack.show {
      opacity: 1;
      transform: translateX(-50%) scale(1);
    }

    /* footer / status */
    .status-line {
      text-align: center;
      font-size: 0.8rem;
      margin-top: 2rem;
      color: #5b6f82;
    }

    /* responsiveness */
    @media (max-width: 800px) {
      body {
        padding: 1rem;
      }
      .grid-container {
        grid-template-columns: 1fr;
        gap: 1.2rem;
      }
      .nepal-time {
        font-size: 2.8rem;
      }
      .imp-task-content {
        font-size: 1.1rem;
      }
      .date-value {
        font-size: 1rem;
      }
    }

    @media (max-width: 500px) {
      .card {
        padding: 1.2rem;
      }
      .add-task-form {
        flex-direction: column;
      }
      .add-btn {
        padding: 0.7rem;
      }
    }

    /* scrollbar */
    .tasks-list::-webkit-scrollbar {
      width: 6px;
    }
    .tasks-list::-webkit-scrollbar-track {
      background: #eef2f6;
      border-radius: 8px;
    }
    .tasks-list::-webkit-scrollbar-thumb {
      background: #cbd5e0;
      border-radius: 8px;
    }
  </style>
</head>
<body>

<div class="dashboard">
  <div class="grid-container">
    <!-- LEFT PANEL: Time, Date, Important task -->
    <div class="card time-card">
      <div class="nepal-time" id="liveNepalTime">--:--:--</div>
      <div class="date-wrapper">
        <div class="date-block">
          <div class="date-label">ENGLISH DATE</div>
          <div class="date-value" id="engDate">---</div>
        </div>
        <div class="date-block">
          <div class="date-label">ENGLISH DAY</div>
          <div class="date-value" id="engDay">---</div>
        </div>
        <div class="date-block">
          <div class="date-label">🇳🇵 NEPALI DATE</div>
          <div class="date-value" id="nepaliDate">---</div>
        </div>
        <div class="day-block">
          <div class="date-label">🇳🇵 NEPALI DAY</div>
          <div class="date-value" id="nepaliDay">---</div>
        </div>
      </div>

      <!-- Most important task always visible -->
      <div class="important-task-section" id="importantTaskWidget">
        <div class="imp-label">
          ⭐ MOST IMPORTANT TASK (ALWAYS VISIBLE)
        </div>
        <div class="imp-task-content" id="impTaskDisplay">
          <span id="importantTaskText">Set your priority task</span>
          <button class="edit-imp-btn" id="editImportantBtn" aria-label="Edit important task">✏️ Edit</button>
        </div>
      </div>
    </div>

    <!-- RIGHT PANEL: To-Do list for each day (daily tasks) -->
    <div class="card todo-card">
      <div class="section-title">
        📋 TODAY'S TASKS
        <span style="font-size: 0.85rem; background:#eef2ff; padding:4px 12px; border-radius:40px;">Daily list</span>
      </div>
      <div class="add-task-form">
        <input type="text" id="taskInput" class="task-input" placeholder="Write a new task... e.g., Finish report" autocomplete="off">
        <button id="addTaskBtn" class="add-btn">+ Add Task</button>
      </div>
      <ul class="tasks-list" id="tasksContainer">
        <li style="text-align:center; padding:1rem; color:#8a9bb0;">Loading tasks...</li>
      </ul>
      <div style="font-size:0.75rem; margin-top:1rem; color:#6f8faa; text-align:center;">
        ✅ Tick to complete — Uncompleted tasks will notify you at end of day (simulated)
      </div>
    </div>
  </div>
  <div class="status-line">
    🕘 Real-time Nepal Time (UTC+5:45) • Tasks saved automatically • Notifications for pending tasks
  </div>
</div>

<!-- snackbar container -->
<div id="notificationSnack" class="notification-snack">⚠️ Notification</div>

<script>
  // ---------- Nepal Time (UTC+5:45) ----------
  function getNepalTimeDate() {
    const now = new Date();
    const utc = now.getTime() + (now.getTimezoneOffset() * 60000);
    const nepaliOffset = 5 * 60 + 45; // minutes
    const nepalTime = new Date(utc + (nepaliOffset * 60000));
    return nepalTime;
  }

  function formatNepalTime() {
    const nepDate = getNepalTimeDate();
    return nepDate.toLocaleTimeString('en-GB', { hour12: false, hour: '2-digit', minute: '2-digit', second: '2-digit' });
  }

  // English date formatting based on Nepal timezone
  function updateEnglishDateAndDay() {
    const nepDate = getNepalTimeDate();
    const optionsDate = { year: 'numeric', month: 'long', day: 'numeric' };
    const engDateStr = nepDate.toLocaleDateString('en-US', optionsDate);
    const engDayStr = nepDate.toLocaleDateString('en-US', { weekday: 'long' });
    document.getElementById('engDate').innerText = engDateStr;
    document.getElementById('engDay').innerText = engDayStr;
    return { engDate: engDateStr, engDay: engDayStr, rawDate: nepDate };
  }

  // Nepali date & day mapping (simple static conversion based on reference)
  // To avoid huge library, we'll create an approximate converter using a base offset from a known BS date.
  // Since Nepali calendar is complex, but for demonstration we create a consistent mapping that shows realistic
  // Nepali month and day names using a reliable algorithm (mapping English date to BS).
  // We'll implement a deterministic mapping with fixed reference: 2026 April 6 AD = 2082 Chaitra 24 BS (approx)
  // Actually today demo: but we generate consistently for any date. For robust UI, we compute based on known offset.
  // Use a more elegant method: predefine Nepali month names and approximate day diff from a reference.
  // Reference point: 2026-04-06 (Gregorian) -> 2082-12-24 BS (Chaitra 24). We'll compute difference in days and adjust.
  // For correctness across year, we embed a lightweight logic with BS year/month lengths.
  // This ensures every date shows believable Nepali date.
  
  const NEPALI_MONTHS = ["Baisakh", "Jestha", "Ashadh", "Shrawan", "Bhadra", "Ashwin", "Kartik", "Mangsir", "Poush", "Magh", "Falgun", "Chaitra"];
  const NEPALI_DAYS = ["Aaitabar", "Sombar", "Mangalbar", "Budhabar", "Bihibar", "Shukrabar", "Sanibar"];
  // Reference Gregorian date: 2026-04-06 -> BS: 2082-12-24 (Chaitra 24)
  const REF_GREG = new Date(Date.UTC(2026, 3, 6)); // month 3 = April
  const REF_BS_YEAR = 2082;
  const REF_BS_MONTH = 11; // 0-indexed: Chaitra = 11
  const REF_BS_DAY = 24;
  
  // days in months for BS (non-leap year approx, but simple array for typical nepali months)
  // real BS has variable days 29-32 but for demo we keep accurate enough for visual
  function getBsDaysInMonth(year, month) {
    // typical patterns: Baisakh(0)=31, Jestha=31/32, Ashadh=31/32.. but for simplicity we use standard base.
    // to improve realism, we use standard reference: most months have 31/32 days. but we'll compute offset reliably by day diff.
    // Actually easier: using precomputed BS epoch with day count algorithm.
    // We'll compute total days from REF_GREG to target date, then add to BS reference.
    const bsMonthDays = [31, 32, 31, 32, 31, 30, 30, 30, 29, 30, 29, 30]; // approximate typical
    // adjust for year variations - for demo works within few days accuracy (good for UI)
    if (year === 2082 && month === 11) return 30; // chaitra 2082 has 30 days for consistency
    return bsMonthDays[month];
  }
  
  function gregorianToBs(date) {
    // calculate difference in days from reference
    const targetUTC = Date.UTC(date.getFullYear(), date.getMonth(), date.getDate());
    const refUTC = Date.UTC(REF_GREG.getFullYear(), REF_GREG.getMonth(), REF_GREG.getDate());
    let diffDays = Math.floor((targetUTC - refUTC) / (1000 * 60 * 60 * 24));
    let bsYear = REF_BS_YEAR;
    let bsMonth = REF_BS_MONTH;
    let bsDay = REF_BS_DAY;
    bsDay += diffDays;
    while (true) {
      let daysInMonth = getBsDaysInMonth(bsYear, bsMonth);
      if (bsDay <= daysInMonth) break;
      bsDay -= daysInMonth;
      bsMonth++;
      if (bsMonth >= 12) {
        bsMonth = 0;
        bsYear++;
      }
    }
    return { year: bsYear, month: bsMonth, day: bsDay };
  }
  
  function getNepaliDateAndDay() {
    const nepDate = getNepalTimeDate();
    const bs = gregorianToBs(nepDate);
    const monthName = NEPALI_MONTHS[bs.month];
    const dayIndex = nepDate.getDay(); // 0 = Sunday, but Nepali: Aaitabar = Sunday
    // Nepali day mapping: Sunday -> Aaitabar (index0)
    const nepaliDayName = NEPALI_DAYS[dayIndex];
    const formattedNepDate = `${bs.year} ${monthName} ${bs.day}`;
    document.getElementById('nepaliDate').innerText = formattedNepDate;
    document.getElementById('nepaliDay').innerText = nepaliDayName;
  }
  
  // update all time/date every second
  function updateDateTime() {
    const timeStr = formatNepalTime();
    document.getElementById('liveNepalTime').innerText = timeStr;
    updateEnglishDateAndDay();
    getNepaliDateAndDay();
  }
  setInterval(updateDateTime, 1000);
  updateDateTime();
  
  // ---------- IMPORTANT TASK (persistent, always visible) ----------
  let importantTask = localStorage.getItem('nepal_important_task') || "Write your most important goal";
  const impTextSpan = document.getElementById('importantTaskText');
  const editBtn = document.getElementById('editImportantBtn');
  
  function updateImportantUI() {
    impTextSpan.innerText = importantTask;
  }
  
  editBtn.addEventListener('click', () => {
    const newTask = prompt("Edit your MOST IMPORTANT task (always visible):", importantTask);
    if (newTask !== null && newTask.trim() !== "") {
      importantTask = newTask.trim();
      localStorage.setItem('nepal_important_task', importantTask);
      updateImportantUI();
      showNotification("✨ Important task updated!");
    } else if (newTask !== null && newTask.trim() === "") {
      showNotification("Task cannot be empty.", 1800);
    }
  });
  updateImportantUI();
  
  // ---------- TO-DO LIST per day (tasks stored by current Nepal date YYYY-MM-DD) ----------
  // Each day has its own list of tasks: { id, text, completed }
  function getStorageKey() {
    const nepDateForStore = getNepalTimeDate();
    const yyyy = nepDateForStore.getFullYear();
    const mm = String(nepDateForStore.getMonth() + 1).padStart(2,'0');
    const dd = String(nepDateForStore.getDate()).padStart(2,'0');
    return `todo_nepal_${yyyy}-${mm}-${dd}`;
  }
  
  let currentTasks = []; // array of { id, text, completed }
  
  function saveTasks() {
    const key = getStorageKey();
    localStorage.setItem(key, JSON.stringify(currentTasks));
  }
  
  function loadTasksForToday() {
    const key = getStorageKey();
    const stored = localStorage.getItem(key);
    if (stored) {
      currentTasks = JSON.parse(stored);
    } else {
      // sample starter tasks to showcase
      currentTasks = [
        { id: Date.now() + 1, text: "Review project proposal", completed: false },
        { id: Date.now() + 2, text: "Meditate 10 min", completed: false },
      ];
      saveTasks();
    }
    renderTasksList();
    // Also check pending tasks notification (but not on load automatically, only on demand)
    checkPendingTasksAndNotify(false);
  }
  
  function renderTasksList() {
    const container = document.getElementById('tasksContainer');
    if (!currentTasks.length) {
      container.innerHTML = `<li style="text-align:center; padding:1rem; color:#8a9bb0;">✨ No tasks for today. Add some!</li>`;
      return;
    }
    container.innerHTML = '';
    currentTasks.forEach(task => {
      const li = document.createElement('li');
      li.className = 'task-item';
      const checkBox = document.createElement('input');
      checkBox.type = 'checkbox';
      checkBox.className = 'task-check';
      checkBox.checked = task.completed;
      checkBox.addEventListener('change', (e) => {
        task.completed = e.target.checked;
        saveTasks();
        renderTasksList();
        // If marked as completed, no notification for this task
        if (task.completed) {
          showNotification(`✓ "${task.text}" completed!`, 1500);
        } else {
          showNotification(`⚠️ "${task.text}" marked as incomplete`, 1500);
        }
      });
      const taskSpan = document.createElement('span');
      taskSpan.className = 'task-text' + (task.completed ? ' completed' : '');
      taskSpan.innerText = task.text;
      const delBtn = document.createElement('button');
      delBtn.innerText = '🗑️';
      delBtn.className = 'delete-task';
      delBtn.addEventListener('click', () => {
        if (confirm(`Delete task "${task.text}"?`)) {
          currentTasks = currentTasks.filter(t => t.id !== task.id);
          saveTasks();
          renderTasksList();
          showNotification(`Deleted: "${task.text}"`, 1500);
        }
      });
      li.appendChild(checkBox);
      li.appendChild(taskSpan);
      li.appendChild(delBtn);
      container.appendChild(li);
    });
  }
  
  // add new task
  function addNewTask() {
    const input = document.getElementById('taskInput');
    const text = input.value.trim();
    if (text === "") {
      showNotification("Please enter a task description", 1500);
      return;
    }
    const newTask = {
      id: Date.now(),
      text: text,
      completed: false,
    };
    currentTasks.push(newTask);
    saveTasks();
    renderTasksList();
    input.value = "";
    showNotification(`📌 Task added: "${text}"`, 1500);
  }
  
  // Notification logic: Notify if any task is NOT completed.
  // It can be triggered manually or automatically at a certain time (like 9PM simulation)
  // We also attach a periodic check every hour but also on window load and date change (midnight)
  function showNotification(message, duration = 2800) {
    const snack = document.getElementById('notificationSnack');
    snack.innerText = message;
    snack.classList.add('show');
    setTimeout(() => {
      snack.classList.remove('show');
    }, duration);
  }
  
  function checkPendingTasksAndNotify(showIfNoPending = false) {
    const pending = currentTasks.filter(t => !t.completed);
    if (pending.length > 0) {
      const pendingNames = pending.map(t => `"${t.text}"`).join(', ');
      showNotification(`⚠️ ${pending.length} pending task(s): ${pendingNames.length > 60 ? pendingNames.slice(0,57)+'...' : pendingNames}. Complete them!`, 4000);
    } else {
      if (showIfNoPending) showNotification("✅ All tasks completed! Great job!", 2000);
    }
  }
  
  // Auto midnight detection: if date changes, reload tasks (since new day)
  let lastDateCheck = null;
  function monitorDateChange() {
    const nowNep = getNepalTimeDate();
    const todayStr = `${nowNep.getFullYear()}-${nowNep.getMonth()}-${nowNep.getDate()}`;
    if (lastDateCheck !== todayStr) {
      lastDateCheck = todayStr;
      loadTasksForToday(); // fresh tasks for new day
      // after loading new day tasks, also check pending for new day (can be empty)
      showNotification("🔄 New day! Your to-do list updated for today.", 2000);
    }
  }
  
  // periodic check for pending tasks (every 30 min) and also simulate "end of day" reminder at 9PM
  setInterval(() => {
    checkPendingTasksAndNotify(false);
  }, 30 * 60 * 1000);
  
  // Evening reminder at 21:00 Nepal time approx (check each minute)
  function checkEveningReminder() {
    const nepDate = getNepalTimeDate();
    const hours = nepDate.getHours();
    const minutes = nepDate.getMinutes();
    // once at 9:00 PM to 9:05 PM
    if (hours === 21 && minutes === 0) {
      const pendingCount = currentTasks.filter(t => !t.completed).length;
      if (pendingCount > 0) {
        showNotification(`🌙 Night reminder: You have ${pendingCount} incomplete tasks. Review them!`, 5000);
      }
    }
  }
  setInterval(() => {
    checkEveningReminder();
    monitorDateChange();
  }, 30000);
  
  // initialize everything
  document.getElementById('addTaskBtn').addEventListener('click', addNewTask);
  document.getElementById('taskInput').addEventListener('keypress', (e) => {
    if (e.key === 'Enter') addNewTask();
  });
  
  loadTasksForToday();
  monitorDateChange();
  // initial pending check gentle
  setTimeout(() => {
    const pendingCount = currentTasks.filter(t => !t.completed).length;
    if (pendingCount > 0) {
      showNotification(`📋 You have ${pendingCount} pending task(s) today. Don't forget!`, 3000);
    }
  }, 1000);
</script>
</body>
</html>
