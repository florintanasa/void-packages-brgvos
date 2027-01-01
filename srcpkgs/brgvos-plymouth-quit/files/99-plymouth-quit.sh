# Quit Plymouth cleanly before Stage 2 if no active display manager is enabled
if command -v plymouth >/dev/null 2>&1 && plymouth --ping 2>/dev/null; then
	_has_dm=0
	for _dm in gdm sddm lightdm lxdm greetd emptty lidm; do
		if [ -L "/etc/runit/runsvdir/default/${_dm}" ] && [ ! -e "/etc/runit/runsvdir/default/${_dm}/down" ]; then
			_has_dm=1
			break
		fi
	done
	if [ "${_has_dm}" -eq 0 ]; then
		plymouth quit
	fi
	unset _dm _has_dm
fi
