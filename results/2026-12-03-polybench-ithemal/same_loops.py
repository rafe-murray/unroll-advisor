"""Exit 1 unless two loops.json files name the same loops (the file paths differ
between the Mac and linux2, so compare id, function, line and block count)."""
import json
import sys


def key(path):
    return [(l["id"], l["function"], l["loc"]["line"], l["blocks"]) for l in json.load(open(path))]


sys.exit(key(sys.argv[1]) != key(sys.argv[2]))
