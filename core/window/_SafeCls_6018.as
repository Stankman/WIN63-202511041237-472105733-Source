package com.sulake.core.window
{
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.services.IInternalWindowServices;
   import com.sulake.core.window.utils._SafeCls_6209;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_6018
   {
      
      function getWindowServices() : IInternalWindowServices;
      
      function getWindowParser() : _SafeCls_6209;
      
      function getDesktopWindow() : _SafeCls_6080;
      
      function registerLocalizationListener(param1:String, param2:_SafeCls_5959) : void;
      
      function removeLocalizationListener(param1:String, param2:_SafeCls_5959) : void;
      
      function findWindowByName(param1:String) : _SafeCls_5959;
      
      function findWindowByTag(param1:String) : _SafeCls_5959;
      
      function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint;
      
      function create(param1:String, param2:String, param3:uint, param4:uint, param5:uint, param6:Rectangle, param7:Function, param8:_SafeCls_5959, param9:uint, param10:Array = null, param11:String = "", param12:Array = null) : _SafeCls_5959;
      
      function destroy(param1:_SafeCls_5959) : Boolean;
      
      function invalidate(param1:_SafeCls_5959, param2:Rectangle, param3:uint) : void;
      
      function getLastError() : Error;
      
      function getLastErrorCode() : int;
      
      function flushError() : void;
      
      function addMouseEventTracker(param1:IInputEventTracker) : void;
      
      function removeMouseEventTracker(param1:IInputEventTracker) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6209 = "_-h1N"
 */
