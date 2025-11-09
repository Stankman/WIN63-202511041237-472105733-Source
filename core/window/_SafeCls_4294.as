package com.sulake.core.window
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils._SafeCls_6061;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_4294
   {
      
      function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_5959 = null, param11:Array = null, param12:String = "") : _SafeCls_5959;
      
      function destroy(param1:_SafeCls_5959) : void;
      
      function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_58 = null) : _SafeCls_5959;
      
      function windowToXMLString(param1:_SafeCls_5959) : String;
      
      function getDesktop(param1:uint) : _SafeCls_6080;
      
      function notify(param1:String, param2:String, param3:Function, param4:uint = 0) : INotify;
      
      function confirm(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_6061;
      
      function confirmWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_6061;
      
      function findWindowByName(param1:String) : _SafeCls_5959;
      
      function findWindowByTag(param1:String) : _SafeCls_5959;
      
      function groupWindowsWithTag(param1:String, param2:Array, param3:int = 0) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4294 = "_-21i"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6080 = "_-jE"
 */
