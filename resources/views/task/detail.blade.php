@extends('layouts.app')

@section('title', 'Task Details')

@section('content')
    <h1>Task Details</h1>
    <a href="{{ route('tasks.index') }}">← Back to list</a>
    <hr>

    <p><strong>ID:</strong> {{ $task->id }}</p>
    <p><strong>Title:</strong> {{ $task->title }}</p>
    <p><strong>Description:</strong> {{ $task->description ?: 'N/A' }}</p>
    <p><strong>Status:</strong> {{ ucfirst(str_replace('_', ' ', $task->status)) }}</p>
    <p><strong>Due Date:</strong> {{ $task->due_date ? $task->due_date->format('Y-m-d') : 'N/A' }}</p>
    <p><strong>Created:</strong> {{ $task->created_at->format('Y-m-d H:i:s') }}</p>
    <p><strong>Updated:</strong> {{ $task->updated_at->format('Y-m-d H:i:s') }}</p>

    <hr>
    <a href="{{ route('tasks.edit', $task) }}">Edit</a>
    <form action="{{ route('tasks.destroy', $task) }}" method="POST" style="display:inline;">
        @csrf
        @method('DELETE')
        <button type="submit" onclick="return confirm('Are you sure?')">Delete</button>
    </form>
@endsection
