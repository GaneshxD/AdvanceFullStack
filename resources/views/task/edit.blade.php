@extends('layouts.app')

@section('title', 'Edit Task')

@section('content')
    <h1>Edit Task</h1>
    <a href="{{ route('tasks.index') }}">← Back to list</a>
    <hr>

    @include('partials.errors')

    <form action="{{ route('tasks.update', $task) }}" method="POST">
        @csrf
        @method('PUT')

        <label>Title:</label><br>
        <input type="text" name="title" value="{{ old('title', $task->title) }}" required><br><br>

        <label>Description:</label><br>
        <textarea name="description" rows="4" cols="50">{{ old('description', $task->description) }}</textarea><br><br>

        <label>Status:</label><br>
        <select name="status" required>
            <option value="pending" {{ old('status', $task->status) == 'pending' ? 'selected' : '' }}>Pending</option>
            <option value="in_progress" {{ old('status', $task->status) == 'in_progress' ? 'selected' : '' }}>In Progress</option>
            <option value="completed" {{ old('status', $task->status) == 'completed' ? 'selected' : '' }}>Completed</option>
        </select><br><br>

        <label>Due Date:</label><br>
        <input type="date" name="due_date" value="{{ old('due_date', $task->due_date ? $task->due_date->format('Y-m-d') : '') }}"><br><br>

        <button type="submit">Update Task</button>
    </form>
@endsection
