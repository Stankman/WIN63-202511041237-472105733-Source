package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.utils.tablet.ITouchAwareWindow;
   import flash.geom.Rectangle;
   
   public class DropMenuItemController extends ButtonController implements _SafeCls_6098, ITouchAwareWindow
   {
      
      public function DropMenuItemController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      public function get menu() : _SafeCls_6144
      {
         var _loc1_:_SafeCls_5959 = parent;
         while(_loc1_)
         {
            if(_loc1_ is _SafeCls_6144)
            {
               break;
            }
            _loc1_ = _loc1_.parent;
         }
         return _loc1_ as _SafeCls_6144;
      }
      
      public function get value() : _SafeCls_5959
      {
         return this;
      }
      
      public function set value(param1:_SafeCls_5959) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6098 = "_-s1c"
 * @identifier _SafeCls_6144 = "_-Qo"
 */
