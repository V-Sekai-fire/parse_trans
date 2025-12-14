%% Compatibility shim for erl_syntax module removed in OTP 26
%% This provides minimal compatibility for parse_trans

-module(erl_syntax_compat).

-export([string/1, atom/1, type/1, revert/1, get_pos/1, 
         function/2, clause/3, implicit_fun/2, integer/1,
         revert_forms/1, subtrees/1, attribute_name/1, 
         attribute_arguments/1, string_value/1, atom_value/1,
         update_tree/2]).

%% Create a string literal syntax tree
string(Str) when is_list(Str) ->
    {string, 0, Str}.

%% Create an atom literal syntax tree  
atom(Atom) when is_atom(Atom) ->
    {atom, 0, Atom}.

%% Create an integer literal syntax tree
integer(Int) when is_integer(Int) ->
    {integer, 0, Int}.

%% Get the position from a syntax tree
get_pos({_, Line, _}) when is_integer(Line) -> Line;
get_pos({_, Line}) when is_integer(Line) -> Line;
get_pos(_) -> 0.

%% Get the type of a syntax tree
type({string, _, _}) -> string;
type({atom, _, _}) -> atom;
type({integer, _, _}) -> integer;
type({function, _, _, _}) -> function;
type({clause, _, _, _}) -> clause;
type({implicit_fun, _, _}) -> implicit_fun;
type({implicit_fun, _, _, _}) -> implicit_fun;
type({attribute, _, _, _}) -> attribute;
type({attribute, _, _, _, _}) -> attribute;
type(_) -> unknown.

%% Revert a syntax tree (for now, just return as-is)
revert(Tree) -> Tree.

%% Revert a list of forms
revert_forms(Forms) -> Forms.

%% Get subtrees (stub - returns empty list for now)
subtrees(_) -> [].

%% Create a function syntax tree
function(Name, Clauses) ->
    {function, 0, Name, Clauses}.

%% Create a clause syntax tree
clause(Patterns, Guards, Body) ->
    {clause, 0, Patterns, Guards, Body}.

%% Create an implicit fun syntax tree
implicit_fun(Name, Arity) ->
    {implicit_fun, 0, Name, Arity}.

%% Get attribute name
attribute_name({attribute, _, Name, _}) -> Name;
attribute_name({attribute, _, Name, _, _}) -> Name;
attribute_name(_) -> undefined.

%% Get attribute arguments
attribute_arguments({attribute, _, _, Args}) -> Args;
attribute_arguments({attribute, _, _, _, Args}) -> Args;
attribute_arguments(_) -> [].

%% Extract string value from syntax tree
string_value({string, _, Str}) -> Str;
string_value(_) -> "undefined".

%% Extract atom value from syntax tree
atom_value({atom, _, Atom}) -> Atom;
atom_value(_) -> undefined.

%% Update tree (stub)
update_tree(Tree, _Fun) -> Tree.

