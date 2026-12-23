function gwclone --description "Bare-clone a repo into a worktree-ready directory and cd into it"
    if test (count $argv) -lt 1; or test (count $argv) -gt 2
        echo "usage: gwclone <repo-url> [directory]" >&2
        return 1
    end

    set -l url $argv[1]
    set -l dir $argv[2]

    # Default directory: the repo name, taken from the last path segment of the URL.
    # Handles git@host:user/repo.git, https://host/user/repo.git and trailing slashes.
    if test -z "$dir"
        set dir (string replace -r '/+$' '' -- $url | string replace -r '^.*[/:]' '' | string replace -r '\.git$' '')
    end

    if test -z "$dir"
        echo "gwclone: could not work out a directory name from '$url'" >&2
        return 1
    end

    if test -e $dir
        echo "gwclone: '$dir' already exists" >&2
        return 1
    end

    mkdir -p -- $dir; or return 1

    if not git clone --bare -- $url $dir/.bare
        rmdir -- $dir 2>/dev/null
        return 1
    end

    # Make the parent directory act as the repo, with worktrees as siblings of .bare.
    echo "gitdir: ./.bare" >$dir/.git

    # A bare clone sets no fetch refspec, so origin/* branches never appear without this.
    git -C $dir config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*'; or return 1
    git -C $dir fetch origin; or return 1

    cd $dir
    echo "Ready in "(pwd)". Add a worktree with:"
    echo "  git worktree add -b <new-branch> <dir> origin/<base-branch>"
end
