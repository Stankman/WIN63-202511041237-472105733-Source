package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.graphics.GraphicContext;
   import com.sulake.core.window.graphics.IGraphicContext;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   
   public class DesktopController extends ActivatorController implements _SafeCls_6080, _SafeCls_6051
   {
      
      public function DesktopController(param1:String, param2:WindowContext, param3:Rectangle)
      {
         super(param1,0,0,0,param2,param3,null,defaultProcedure,null,null,0);
      }
      
      public function get mouseX() : int
      {
         return getDisplayObject().stage.mouseX;
      }
      
      public function get mouseY() : int
      {
         return getDisplayObject().stage.mouseY;
      }
      
      override public function set parent(param1:_SafeCls_5959) : void
      {
         throw new Error("Desktop window doesn\'t have parent!");
      }
      
      override public function set procedure(param1:Function) : void
      {
         _SafeStr_7354 = param1 ?? defaultProcedure;
      }
      
      override public function get host() : _SafeCls_5959
      {
         return this;
      }
      
      override public function get desktop() : _SafeCls_6080
      {
         return this;
      }
      
      override public function getGraphicContext(param1:Boolean) : IGraphicContext
      {
         if(param1 && !_SafeStr_6564)
         {
            _SafeStr_6564 = new GraphicContext("GC {" + _name + "}",256,rectangle);
            GraphicContext(_SafeStr_6564).mouseEnabled = true;
            GraphicContext(_SafeStr_6564).doubleClickEnabled = true;
         }
         return _SafeStr_6564;
      }
      
      public function getActiveWindow() : _SafeCls_5959
      {
         return getActiveChild();
      }
      
      public function setActiveWindow(param1:_SafeCls_5959) : _SafeCls_5959
      {
         return setActiveChild(param1);
      }
      
      public function getDisplayObject() : DisplayObject
      {
         return getGraphicContext(true) as DisplayObject;
      }
      
      public function setDisplayObject(param1:DisplayObject) : void
      {
         getGraphicContext(true).setDisplayObject(param1);
      }
      
      override public function invalidate(param1:Rectangle = null) : void
      {
      }
      
      private function defaultProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_6564 = "_-B2t"
 * @identifier _SafeStr_7354 = "_-Wp"
 */
