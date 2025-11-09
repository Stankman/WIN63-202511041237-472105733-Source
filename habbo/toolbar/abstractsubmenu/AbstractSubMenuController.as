package com.sulake.habbo.toolbar.abstractsubmenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.toolbar.BottomBarLeft;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import flash.geom.Rectangle;
   
   public class AbstractSubMenuController implements _SafeCls_6154
   {
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6638:BottomBarLeft;
      
      private var _window:_SafeCls_5986;
      
      private var _unseenItemCounters:_SafeCls_58;
      
      private var _SafeStr_9315:String;
      
      private var _disposed:Boolean;
      
      public function AbstractSubMenuController(param1:HabboToolbar, param2:BottomBarLeft, param3:String, param4:String)
      {
         super();
         _unseenItemCounters = new _SafeCls_58();
         _toolbar = param1;
         _SafeStr_6638 = param2;
         _SafeStr_9315 = param4;
         _toolbar.events.addEventListener("HTE_TOOLBAR_CLICK",onToolbarClick);
         var _loc5_:XmlAsset = _toolbar.assets.getAssetByName(param3) as XmlAsset;
         _window = _toolbar.windowManager.buildFromXML(_loc5_.content as XML,2) as _SafeCls_5986;
         _window.visible = false;
         _window.procedure = windowProcedure;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc6_:IRegionWindow = null;
         if(param2 is IRegionWindow)
         {
            _loc6_ = param2 as IRegionWindow;
            var _loc5_:IStaticBitmapWrapperWindow = _loc6_.findChildByName(param2.name + "_icon_color") as IStaticBitmapWrapperWindow;
            var _loc3_:IStaticBitmapWrapperWindow = _loc6_.findChildByName(param2.name + "_icon_grey") as IStaticBitmapWrapperWindow;
            var _loc4_:ITextWindow = _loc6_.findChildByName("field_text") as ITextWindow;
            switch(param1.type)
            {
               case "WME_OVER":
               case "WME_OUT":
                  break;
               case "WME_CLICK":
                  _window.visible = false;
                  if(_toolbar != null)
                  {
                     onSubMenuItemClick(param2.name);
                  }
            }
         }
      }
      
      protected function onSubMenuItemClick(param1:String) : void
      {
      }
      
      protected function onToolbarClick(param1:HabboToolbarEvent) : void
      {
         if(param1.iconId == _SafeStr_9315)
         {
            toggleVisibility();
         }
         else
         {
            _window.visible = false;
         }
      }
      
      public function toggleVisibility() : void
      {
         _window.visible = !_window.visible;
         reposition();
      }
      
      public function reposition() : void
      {
         _window.x = 3;
         _window.y = _SafeStr_6638.window.top - _window.height;
      }
      
      public function getIconPosition(param1:String) : Rectangle
      {
         var _loc2_:Rectangle = null;
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc3_)
         {
            _loc2_ = _loc3_.rectangle;
            _loc2_.x += _window.x + _loc3_.width / 2;
            _loc2_.y += _window.y + _loc3_.height / 2;
            _window.visible = true;
         }
         return _loc2_;
      }
      
      public function getIcon(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_)
         {
            _window.visible = true;
         }
         return _loc2_;
      }
      
      public function getUnseenItemCounter(param1:String) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc4_:* = param1;
         if(!_loc4_)
         {
            _SafeCls_48.log("[Toolbar] Unknown icon type for unseen item counter for iconId: " + param1);
         }
         var _loc3_:_SafeCls_5986 = _unseenItemCounters.getValue(param1) as _SafeCls_5986;
         if(!_loc3_)
         {
            _loc3_ = _toolbar.windowManager.createUnseenItemCounter();
            _loc2_ = _window.findChildByName(_loc4_) as _SafeCls_5986;
            if(_loc2_)
            {
               _loc2_.addChild(_loc3_);
               _loc3_.x = _loc2_.width - _loc3_.width - 5;
               _loc3_.y = 5;
               _unseenItemCounters.add(param1,_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function setUnseenItemCount(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_5986 = getUnseenItemCounter(param1);
         if(!_loc3_)
         {
            return;
         }
         if(param2 < 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = " ";
         }
         else if(param2 > 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = param2.toString();
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      protected function get toolbar() : HabboToolbar
      {
         return _toolbar;
      }
      
      protected function get toolbarView() : BottomBarLeft
      {
         return _SafeStr_6638;
      }
      
      protected function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      protected function get unseenItemCounters() : _SafeCls_58
      {
         return _unseenItemCounters;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _toolbar.events.removeEventListener("HTE_TOOLBAR_CLICK",onToolbarClick);
         _SafeStr_6638 = null;
         _toolbar = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6154 = "_-s4"
 * @identifier _SafeStr_6638 = "_-b1A"
 * @identifier _SafeStr_9315 = "_-mi"
 */
