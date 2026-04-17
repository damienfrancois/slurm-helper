"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"
" Vim syntax file for completion for Slurm
"
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"  Copyright (C) 2012 Damien Franois. <damien.francois@uclouvain.Be>
"  Written by Damien Franois. <damien.francois@uclouvain.Be>.
"
"  This file is part of Slurm, a resource management program.
"  For details, see <https://slurm.schedmd.com/>.
"  Please also read the included file: DISCLAIMER.
"
"  Slurm is free software; you can redistribute it and/or modify it under
"  the terms of the GNU General Public License as published by the Free
"  Software Foundation; either version 2 of the License, or (at your option)
"  any later version.
"
"  In addition, as a special exception, the copyright holders give permission
"  to link the code of portions of this program with the OpenSSL library under
"  certain conditions as described in each individual source file, and
"  distribute linked combinations including the two. You must obey the GNU
"  General Public License in all respects for all of the code used other than
"  OpenSSL. If you modify file(s) with this exception, you may extend this
"  exception to your version of the file(s), but you are not obligated to do
"  so. If you do not wish to do so, delete this exception statement from your
"  version.  If you delete this exception statement from all source files in
"  the program, then also delete it here.
"
"  Slurm is distributed in the hope that it will be useful, but WITHOUT ANY
"  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
"  FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
"  details.
"
"  You should have received a copy of the GNU General Public License along
"  with Slurm; if not, write to the Free Software Foundation, Inc.,
"  51 Franklin Street, Fifth Floor, Boston, MA 02110-1301  USA.
"
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" handling /bin/sh with is_kornshell/is_sh {{{1
" b:is_sh is set when "#! /bin/sh" is found;
" However, it often is just a masquerade by bash (typically Linux)
" or kornshell (typically workstations with Posix "sh").
" So, when the user sets "is_bash" or "is_kornshell",
" a b:is_sh is converted into b:is_bash/b:is_kornshell,
" respectively.
if !exists("b:is_kornshell") && !exists("b:is_bash")
  if exists("g:is_posix") && !exists("g:is_kornshell")
   let g:is_kornshell= g:is_posix
  endif
  if exists("g:is_kornshell")
    let b:is_kornshell= 1
    if exists("b:is_sh")
      unlet b:is_sh
    endif
  elseif exists("g:is_bash")
    let b:is_bash= 1
    if exists("b:is_sh")
      unlet b:is_sh
    endif
  else
    let b:is_sh= 1
  endif
endif

" Slurm: {{{1
" ===================
" Slurm SBATCH comments are one liners beginning with #SBATCH and containing
" the keyword (i.e.SBATCH), one option, and one optional value.
syn region	shSlurmComment start="^#SBATCH" end="\n" oneline contains=shSlurmKeyword,shSlurmOption,shSlurmValue
" all shSlurmString are suspect; they probably could be narrowed down to more
" specific regular expressions. Typical example is --mail-type or --begin
syn match	shSlurmKeyword	contained	'#SBATCH\s*'
syn match	shSlurmOption	contained	'--account\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-A\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--acctg-freq\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--extra-node-info\(=\|\s\+\)' nextgroup=shSlurmNodeInfo
syn match	shSlurmOption	contained	'-B\s*' nextgroup=shSlurmNodeInfo
syn match	shSlurmOption	contained	'--socket-per-node\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--cores-per-socket\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--threads-per-core\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--begin\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-b\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--comment\(=\|\s\+\)' nextgroup=shSlurmIdentifier
syn match	shSlurmOption	contained	'--constraint\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-C\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--contiguous' nextgroup=comment
syn match	shSlurmOption	contained	'--cpu-bind\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--cpus-per-task\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'-c\s*' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--dependency\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-d\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--workdir\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--error\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-e\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--exclusive' nextgroup=comment
syn match	shSlurmOption	contained	'--nodefile\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-F\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--get-user-env'
syn match	shSlurmOption	contained	'--get-user-env\(=\|\s\+\)' nextgroup=shSlurmEnv
syn match	shSlurmOption	contained	'--gid\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--hint\(=\|\s\+\)' nextgroup=shSlurmHint
syn match	shSlurmOption	contained	'--immediate' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--input\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-i\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--job-name\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-J\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--job-id\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--no-kill' nextgroup=comment
syn match	shSlurmOption	contained	'-k' nextgroup=comment
syn match	shSlurmOption	contained	'--licences\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-L\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--distribution\(=\|\s\+\)' nextgroup=shSlurmDist
syn match	shSlurmOption	contained	'-m\s*' nextgroup=shSlurmDist
syn match	shSlurmOption	contained	'--mail-user\(=\|\s\+\)' nextgroup=shSlurmEmail
syn match	shSlurmOption	contained	'--mail-type\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--mem\(=\|\s\+\)' nextgroup=shSlurmSuffixedNumber
syn match	shSlurmOption	contained	'--mem-per-cpu\(=\|\s\+\)' nextgroup=shSlurmSuffixedNumber
syn match	shSlurmOption	contained	'--mem-bind\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--mincores\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--mincpus\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--minsockets\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--minthreads\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--nodes\(=\|\s\+\)' nextgroup=shSlurmInterval
syn match	shSlurmOption	contained	'-N\s*' nextgroup=shSlurmInterval
syn match	shSlurmOption	contained	'--ntasks\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'-n\s*' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--network\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--nice' nextgroup=comment
syn match	shSlurmOption	contained	'--nice\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--gpus\(=\|\s\+\)' nextgroup=shSlurmTypedNumber
syn match	shSlurmOption	contained	'-G\s*' nextgroup=shSlurmTypedNumber
syn match	shSlurmOption	contained	'--no-requeue' nextgroup=comment
syn match	shSlurmOption	contained	'--ntasks-per-core\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--ntasks-per-socket\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--ntasks-per-node\(=\|\s\+\)' nextgroup=shSlurmNumber
syn match	shSlurmOption	contained	'--overcommit' nextgroup=comment
syn match	shSlurmOption	contained	'-O' nextgroup=comment
syn match	shSlurmOption	contained	'--output\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-o\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--open-mode\(=\|\s\+\)' nextgroup=shSlurmMode
syn match	shSlurmOption	contained	'--partition\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-p\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--propagate' nextgroup=comment
syn match	shSlurmOption	contained	'--propagate\(=\|\s\+\)' nextgroup=shSlurmPropag
syn match	shSlurmOption	contained	'--quiet' nextgroup=comment
syn match	shSlurmOption	contained	'-Q' nextgroup=comment
syn match	shSlurmOption	contained	'--requeue' nextgroup=comment
syn match	shSlurmOption	contained	'--reservation\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--share' nextgroup=comment
syn match	shSlurmOption	contained	'--signal\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--time\(=\|\s\+\)' nextgroup=shSlurmDuration
syn match	shSlurmOption	contained	'-t\s*' nextgroup=shSlurmDuration
syn match	shSlurmOption	contained	'--tmp\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--uid\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--nodelist\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-w\s*' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--wckey\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'--gres\(=\|\s\+\)' nextgroup=shSlurmStringGres
syn match	shSlurmOption	contained	'--wrap\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'hetjob' nextgroup=comment
syn match	shSlurmOption	contained	'--exclude\(=\|\s\+\)' nextgroup=shSlurmString
syn match	shSlurmOption	contained	'-x\s*' nextgroup=shSlurmString
syn region	shSlurmValue start="=" end="$" contains=shSlurmNoshSlurmEnvdeInfo,shSlurmString,shSlurmMailType,shSlurmIdentifier,shSlurmEnv,shSlurmHint,shSlurmMode,shSlurmPropag,shSlurmInterval,shSlurmDist,shSlurmEmail
syn match	shSlurmNumber	contained	'\d\d*' nextgroup=comment
syn match	shSlurmSuffixedNumber	contained	'\d\+[KMGT]\?' nextgroup=comment
syn match	shSlurmDuration	contained	'"\?\d\d*\(:\d\d\)\{,2}"\?' nextgroup=comment
syn match	shSlurmNodeInfo	contained	'"\?\d\d*\(:\d\d*\)\{,2}"\?' nextgroup=comment
syn match	shSlurmDuration	contained	'"\?\d\d*-\d\=\d\(:\d\d\)\{,2}"\?' nextgroup=comment
syn match	shSlurmInterval	contained	'\d\d*\(-\d*\)\=' nextgroup=comment
syn match	shSlurmString	contained	'[^#]*' nextgroup=comment
syn match	shSlurmStringGres	contained	'[a-zA-Z]\+:\([a-zA-Z0-9]\+:\)\?[0-9]\+[kKmMgGtTpP]\?' nextgroup=comment
syn match	shSlurmTypedNumber	contained	'\([a-zA-Z]\+:\)\?[0-9]\+[kKmMgGtTpP]\?' nextgroup=comment
syn match	shSlurmEnv	contained	'\d*L\=S\=' nextgroup=comment
syn keyword	shSlurmHint	contained	compute_bound memory_bound nomultithread multithread nextgroup=comment
syn keyword	shSlurmMode	contained	append truncate nextgroup=comment
syn keyword	shSlurmPropag	contained	ALL AS CORE CPU DATA FSIZE MEMLOCK NOFILE CPROC RSS STACK nextgroup=comment
syn keyword	shSlurmDist	contained	block cyclic arbitrary nextgroup=comment
syn match	shSlurmDist	contained	'plane\(=.*\)\=' nextgroup=comment
syn match	shSlurmEmail	contained	'"\?[-a-zA-Z0-9.+]*@[-a-zA-Z0-9.+]*"\?' nextgroup=comment
syn match	comment	contained	'\s*#.*'

"Anything that is not recognized is marked as error
hi def link shSlurmComment	Error
"The #SBATCH keyword
hi def link shSlurmKeyword	Function
"The option
hi def link shSlurmOption	Operator
"The values
hi def link shSlurmDuration	Special
hi def link shSlurmString	Special
hi def link shSlurmMailType	Special
hi def link shSlurmNumber	Special
hi def link shSlurmSuffixedNumber	Special
hi def link shSlurmSep	Special
hi def link shSlurmNodeInfo	Special
hi def link shSlurmEnv	Special
hi def link shSlurmHint	Special
hi def link shSlurmMode	Special
hi def link shSlurmPropag	Special
hi def link shSlurmInterval	Special
hi def link shSlurmDist	Special
hi def link shSlurmEmail	Special
