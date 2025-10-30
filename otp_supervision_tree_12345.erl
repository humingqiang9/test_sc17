%% OTP Supervision Tree Example
%% This module demonstrates a complete OTP application supervision tree

-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_supervisor/0]).

%% ===================================================================
%% Application callbacks
%% ===================================================================

start(_StartType, _StartArgs) ->
    start_supervisor().

stop(_State) ->
    ok.

%% ===================================================================
%% API functions
%% ===================================================================

start_supervisor() ->
    %% Start the supervisor with a one_for_one restart strategy
    %% This means if a child process dies, only that process is restarted
    supervisor:start_link({local, tree_supervisor}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks (behaviour is implicit in application module)
%% ===================================================================

init([]) ->
    %% Define child specifications for the supervision tree
    ChildSpecs = [
        %% Worker process 1
        {worker1, 
         {gen_server, start_link, [simple_worker, [], []]}, 
         permanent, 
         5000, 
         worker, 
         [simple_worker]},
        
        %% Worker process 2
        {worker2, 
         {gen_server, start_link, [another_worker, [], []]}, 
         permanent, 
         5000, 
         worker, 
         [another_worker]}
    ],
    
    %% Define the supervision strategy
    %% {RestartStrategy, MaxR, MaxT}
    %% one_for_one: if a child dies, only that child is restarted
    %% MaxR: maximum restarts allowed (in MaxT seconds)
    %% MaxT: time period for restarts
    SupFlags = {one_for_one, 5, 10},
    
    {ok, {SupFlags, ChildSpecs}}.