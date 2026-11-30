@extends('layouts.app')

@section('title', 'Create Task')

@section('content')
    <h1>Create New Task</h1>
    <a href="{{ route('tasks.index') }}">← Back to list</a>
    <hr>

    @include('partials.errors')

    <form action="{{ route('tasks.store') }}" method="POST">
        @csrf

        <label>Title:</label><br>
        <input type="text" name="title" value="{{ old('title') }}" required><br><br>

        <label>Description:</label><br>
        <textarea name="description" rows="4" cols="50">{{ old('description') }}</textarea><br><br>

        <label>Status:</label><br>
        <select name="status" required>
            <option value="pending" {{ old('status') == 'pending' ? 'selected' : '' }}>Pending</option>
            <option value="in_progress" {{ old('status') == 'in_progress' ? 'selected' : '' }}>In Progress</option>
            <option value="completed" {{ old('status') == 'completed' ? 'selected' : '' }}>Completed</option>
        </select><br><br>

        <label>Due Date:</label><br>
        <input type="date" name="due_date" value="{{ old('due_date') }}"><br><br>

        <button type="submit">Create Task</button>
    </form>
@endsection
