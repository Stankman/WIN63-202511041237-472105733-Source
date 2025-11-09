package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.motion.Combo;
   import com.sulake.core.window.motion.EaseOut;
   import com.sulake.core.window.motion.MoveBy;
   import com.sulake.core.window.motion.ResizeTo;
   import com.sulake.core.window.motion._SafeCls_6228;
   import flash.display.BitmapData;
   
   public class _SafeCls_6232 extends Tab
   {
      
      protected static const ICON:String = "icon";
      
      protected static const _SafeStr_10514:String = "text";
      
      protected static const HEADER:String = "header";
      
      protected static const LABEL:String = "label";
      
      protected static const _SafeStr_10538:String = "button";
      
      private static const _SafeStr_10861:String = "add_friends_tab_xml";
      
      private static const ICON_RESOURCE:String = "find_friends_icon_png";
      
      private static var _SafeStr_8611:int = -1;
      
      private static const DEFAULT_COLOR:uint = 8374494;
      
      private static const _SafeStr_10302:uint = 9560569;
      
      private static const _SafeStr_8462:Array = [];
      
      private static const _SafeStr_8426:Array = [];
      
      public function _SafeCls_6232()
      {
         super();
      }
      
      public static function allocate() : _SafeCls_6232
      {
         var _loc1_:_SafeCls_6232 = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new _SafeCls_6232();
         _loc1_._SafeStr_6627 = false;
         _loc1_._window = _loc1_.allocateEntityWindow();
         return _loc1_;
      }
      
      public function allocateEntityWindow() : _SafeCls_5986
      {
         var _loc1_:_SafeCls_5986 = _SafeStr_8426.length > 0 ? _SafeStr_8426.pop() : WINDOWING.buildFromXML(ASSETS.getAssetByName("add_friends_tab_xml").content as XML) as _SafeCls_5986;
         var _loc4_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("header"));
         _loc1_.addEventListener("WME_CLICK",onMouseClick);
         _loc1_.addEventListener("WME_OVER",onMouseOver);
         _loc1_.addEventListener("WME_OUT",onMouseOut);
         _loc4_.addEventListener("WME_CLICK",onMouseClick);
         _loc4_.addEventListener("WME_OVER",onMouseOver);
         _loc4_.addEventListener("WME_OUT",onMouseOut);
         if(_SafeStr_8611 < 0)
         {
            _SafeStr_8611 = _loc1_.height;
         }
         _loc1_.height = HEIGHT;
         var _loc3_:_SafeCls_6139 = _loc1_.findChildByName("icon") as _SafeCls_6139;
         _loc3_.disposesBitmap = false;
         if(ASSETS.getAssetByName("find_friends_icon_png") != null)
         {
            _loc3_.bitmap = ASSETS.getAssetByName("find_friends_icon_png").content as BitmapData;
         }
         var _loc2_:_SafeCls_5959 = _loc1_.findChildByName("button");
         _loc2_.addEventListener("WME_CLICK",onButtonClick);
         var _loc5_:_SafeCls_5959 = _loc1_.findChildByName("text");
         _loc5_.visible = false;
         return _loc1_;
      }
      
      private function releaseEntityWindow(param1:_SafeCls_5986) : void
      {
         var _loc2_:IRegionWindow = null;
         if(param1 && !param1.disposed)
         {
            param1.procedure = null;
            param1.removeEventListener("WME_CLICK",onMouseClick);
            param1.removeEventListener("WME_OVER",onMouseOver);
            param1.removeEventListener("WME_OUT",onMouseOut);
            _loc2_ = IRegionWindow(param1.findChildByName("header"));
            _loc2_.removeEventListener("WME_CLICK",onMouseClick);
            _loc2_.removeEventListener("WME_OVER",onMouseOver);
            _loc2_.removeEventListener("WME_OUT",onMouseOut);
            param1.findChildByName("button").removeEventListener("WME_CLICK",onButtonClick);
            param1.findChildByName("text").visible = false;
            param1.width = WIDTH;
            param1.height = HEIGHT;
            if(_SafeStr_8426.indexOf(param1) == -1)
            {
               _SafeStr_8426.push(param1);
            }
         }
      }
      
      override public function select(param1:Boolean) : void
      {
         if(!selected)
         {
            if(param1 && false)
            {
               _SafeCls_6228.runMotion(new Combo(new EaseOut(new ResizeTo(_window,80,_window.width,_SafeStr_8611),3),new EaseOut(new MoveBy(_window,80,_window.x,-(_SafeStr_8611 - HEIGHT)),3)));
            }
            else
            {
               _window.height = _SafeStr_8611;
               _window.y -= _window.height - HEIGHT;
            }
            _window.findChildByName("text").visible = true;
            super.select(param1);
         }
      }
      
      override public function deselect(param1:Boolean) : void
      {
         if(selected)
         {
            _window.y = 0;
            _window.height = HEIGHT;
            _window.findChildByName("text").visible = false;
            super.deselect(param1);
         }
      }
      
      override public function recycle() : void
      {
         if(!disposed)
         {
            if(!_SafeStr_6627)
            {
               if(_window)
               {
                  releaseEntityWindow(_window);
                  _window = null;
               }
               _SafeStr_6627 = true;
               _SafeStr_8462.push(this);
            }
         }
      }
      
      override protected function expose() : void
      {
         super.expose();
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      override protected function conceal() : void
      {
         super.conceal();
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      private function onButtonClick(param1:WindowMouseEvent) : void
      {
         if(!disposed && !recycled)
         {
            DATA.findNewFriends();
            deselect(true);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6228 = "_-W1e"
 * @identifier _SafeCls_6232 = "_-d1B"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_8426 = "_-m1M"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_8611 = "_-S1p"
 * @identifier _SafeStr_10302 = "_-gf"
 * @identifier _SafeStr_10514 = "_-E1e"
 * @identifier _SafeStr_10538 = "_-T1I"
 * @identifier _SafeStr_10861 = "_-Z1U"
 */
