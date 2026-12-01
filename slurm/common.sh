module list

WRAPPER=$1
shift

ENV_BEFORE=$(export -p)
VARS_BEFORE=$(compgen -e)
STACK_BEFORE=$(ulimit -s)

# Save a standalone copy of the job script with the wrapper's environment
# changes and final command inlined, then run the command.
run() {
    local marker='^source slurm\/common\.sh'
    {
        sed "/$marker/,\$d" "$0"
        echo
        echo "module reset"
        [[ $HOSTNAME == nid* ]] && echo "module use /appl/local/csc/modulefiles"
        echo "module load" $(module -t list 2>&1 | sed '/:$/d; s/ *([^)]*)$//')
        echo
        grep -vxF -f <(echo "$ENV_BEFORE") <(export -p) | grep -v '^declare -x _=' | sed 's/^declare -x/export/'
        grep -vxF -f <(compgen -e) <<< "$VARS_BEFORE" | sed 's/^/unset /'
        [[ $(ulimit -s) != "$STACK_BEFORE" ]] && echo "ulimit -s $(ulimit -s)"
        echo
        echo "${*//-$SLURM_JOBID/-\$SLURM_JOBID}"
        sed "1,/$marker/d" "$0"
    } | cat -s > "jobscripts/$SLURM_JOBID.sh"

    (set -x; "$@")
}

source "$WRAPPER" "$@"

(set -x; date)
