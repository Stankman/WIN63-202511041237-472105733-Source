package com.sulake.core.window
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_4293
   {
      
      function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_5959 = null, param11:Array = null, param12:String = "") : _SafeCls_5959;
      
      function destroy(param1:_SafeCls_5959) : void;
      
      function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_58 = null) : _SafeCls_5959;
      
      function windowToXMLString(param1:_SafeCls_5959) : String;
      
      function getLayoutByTypeAndStyle(param1:uint, param2:uint) : XML;
      
      function getDefaultsByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct;
      
      function getRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer;
      
      function getThemeManager() : IThemeManager;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4293 = "_-e1f"
 * @identifier _SafeCls_5959 = "_-02Z"
 */
