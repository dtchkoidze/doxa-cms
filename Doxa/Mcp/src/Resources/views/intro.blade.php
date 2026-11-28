@extends($wrapper)
@section('content')
    <div class="w-full max-w-sm px-4 py-8 mx-auto sm:px-6">
        <h1 class="mb-4 text-3xl font-bold text-gray-800 dark:text-gray-100">{{ $title }}</h1>

        <div class="mcp-oauth-intro-body mb-6 text-sm leading-relaxed text-gray-700 dark:text-gray-300 [&>p]:mb-3 [&>p:last-child]:mb-0">
            {!! $body !!}
        </div>

        <div class="pt-5 mt-6 flex justify-between gap-3">
            <a href="{{ $loginUrl }}" class="btn-primary">{{ $loginLabel }}</a>
            <a href="{{ $registerUrl }}" class="btn-secondary">{{ $registerLabel }}</a>
        </div>
    </div>
@endsection