package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Rectangle;
   
   public class TabButtonController extends SelectableController implements ITabButtonWindow
   {
      
      private static const CONTENT_TAG:String = "TAB_BUTTON_CONTENT";
      
      private static const LABEL_TAG:String = "TAB_BUTTON_TITLE";
      
      private static const ICON_TAG:String = "TAB_BUTTON_ICON";
      
      public function TabButtonController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 1;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function set caption(param1:String) : void
      {
         super.caption = param1;
         var _loc2_:_SafeCls_5959 = findChildByTag("TAB_BUTTON_TITLE");
         if(_loc2_ != null)
         {
            _loc2_.caption = param1;
         }
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         if(param2.type == "WE_CHILD_RESIZED")
         {
            WindowController.resizeToAccommodateChildren(this);
         }
         return super.update(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 */
