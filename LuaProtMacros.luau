if (LPH_OBFUSCATED) then
    return;
end;

lp_key = math["random"](1, 1e9);
LP_INIT = function(Func)
    assert(typeof(Func) == "function", `invalid argument #1 to 'LP_INIT' (function expected, got {typeof(Func)})`);
    Func();
end;

LP_VMIFY = function(...) return (...); end;
LP_SECURE_REQUEST = clonefunction(getgenv()["request"]);

LP_BLACKLIST = function(Reason)
    assert(typeof(Reason) == "string", `invalid argument #1 to 'LP_BLACKLIST' (string expected, got {typeof(Reason)})`);
    print(`Blacklisted: {Reason}`);
end;

LP_ENCSTR = function(String)
    assert(typeof(String) == "string", `invalid argument #1 to 'LP_ENCSTR' (string expected, got {typeof(String)})`);
    return String;
end;
