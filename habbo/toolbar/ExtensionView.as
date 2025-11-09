package com.sulake.habbo.toolbar
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.toolbar.events.ExtensionViewEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class ExtensionView implements IExtensionView
   {
      
      private static const MARGIN:int = 3;
      
      private static const PURSE_EXTENSION_OFFSET:int = -8;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6612:IItemListWindow;
      
      private var _items:_SafeCls_58;
      
      private var _disposed:Boolean = false;
      
      private var _landingView:Boolean = false;
      
      private var _SafeStr_7177:Array = [];
      
      private var _windowManager:_SafeCls_4295;
      
      private var _extraMargin:int = 0;
      
      public function ExtensionView(param1:_SafeCls_4295, param2:_SafeCls_55, param3:HabboToolbar)
      {
         super();
         _toolbar = param3;
         _windowManager = param1;
         var _loc5_:XmlAsset = param2.getAssetByName("extension_grid_xml") as XmlAsset;
         if(_loc5_)
         {
            _SafeStr_6612 = param1.buildFromXML(_loc5_.content as XML,1) as IItemListWindow;
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6612.desktop;
         if(_SafeStr_6612)
         {
            _SafeStr_6612.x = _loc4_.width - _SafeStr_6612.width - 3 - extraMargin;
            _SafeStr_6612.y = 3;
            _SafeStr_6612.visible = true;
         }
         else
         {
            _SafeCls_114.error("Unable to initialize Toolbar Extension view window from xml asset",false);
         }
         _items = new _SafeCls_58();
      }
      
      public function dispose() : void
      {
         var _loc1_:Array = null;
         var _loc2_:* = null;
         if(!_disposed)
         {
            _loc1_ = _items.getKeys();
            for each(_loc2_ in _loc1_)
            {
               detachExtension(_loc2_);
            }
            if(_SafeStr_6612)
            {
               _SafeStr_6612.dispose();
               _SafeStr_6612 = null;
            }
            _SafeStr_7177 = null;
            _toolbar = null;
            _items = null;
            _disposed = true;
         }
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_6612 && _SafeStr_6612.visible;
      }
      
      public function get screenHeight() : uint
      {
         if(!_SafeStr_6612)
         {
            return 0;
         }
         return _SafeStr_6612.height + _SafeStr_6612.y;
      }
      
      public function attachExtension(param1:String, param2:_SafeCls_5959, param3:int = -1, param4:Array = null) : void
      {
         if(!_disposed)
         {
            if(_items.getValue(param1))
            {
               return;
            }
            _items.add(param1,param2);
            param3 = param4 != null ? resolveIndex(param4) : param3;
            if(param3 == -1)
            {
               _SafeStr_7177.push(param2);
            }
            else
            {
               _SafeStr_7177.splice(param3,0,param2);
            }
            if(_SafeStr_6612)
            {
               _toolbar.createAndAttachDimmerWindow(param2 as _SafeCls_5986);
               refreshItemWindow();
            }
            queueResizeEvent();
         }
      }
      
      public function hasExtension(param1:String) : Boolean
      {
         return _items.getValue(param1) != null;
      }
      
      private function getKeyForWindow(param1:_SafeCls_5959) : String
      {
         var _loc2_:int = int(_items.getValues().indexOf(param1));
         if(_loc2_ != -1)
         {
            return _items.getKeys()[_loc2_];
         }
         return "";
      }
      
      public function refreshItemWindow() : void
      {
         var _loc2_:String = null;
         _SafeStr_6612.removeListItems();
         for each(var _loc1_ in _SafeStr_7177)
         {
            _loc2_ = getKeyForWindow(_loc1_);
            if(_loc2_.indexOf("new_feature") == 0)
            {
               _SafeStr_6612.addListItem(_loc1_);
               continue;
            }
            switch(_loc2_)
            {
               case "logout_tools":
               case "purse_credits":
               case "purse_engagement_currency":
               case "purse_habbo_club":
               case "purse_seasonal_currency":
               case "talent_promo":
               case "club_promo":
               case "vip_quests":
               case "video_offers":
               case "settings":
               case "phone_number":
               case "verification_code":
               case "return_gift":
               case "new_feature":
               case "targeted_offer":
                  _SafeStr_6612.addListItem(_loc1_);
                  break;
               case "purse":
                  _SafeStr_6612.addListItem(_loc1_);
                  _SafeStr_6612.y = 3 + -8;
                  break;
               default:
                  if(!_landingView)
                  {
                     _SafeStr_6612.addListItem(_loc1_);
                  }
            }
         }
         _SafeStr_6612.arrangeListItems();
         _SafeStr_6612.invalidate();
      }
      
      private function resolveIndex(param1:Array) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7177.length)
         {
            if(param1.indexOf(_SafeStr_7177[_loc2_].name) > -1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function detachExtension(param1:String) : void
      {
         if(!_disposed)
         {
            var _loc2_:_SafeCls_5986 = _items[param1];
            _items.remove(param1);
            queueResizeEvent();
         }
      }
      
      private function queueResizeEvent() : void
      {
         var _loc1_:Timer = new Timer(25,1);
         _loc1_.addEventListener("timerComplete",onResizeTimer);
         _loc1_.start();
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         if(_toolbar)
         {
            _toolbar.events.dispatchEvent(new ExtensionViewEvent("EVE_EXTENSION_VIEW_RESIZED"));
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_6612)
         {
            _SafeStr_6612.visible = param1;
         }
      }
      
      public function removeDimmers() : void
      {
         for each(var _loc1_ in _SafeStr_7177)
         {
            _toolbar.removeDimmer(_loc1_);
         }
      }
      
      public function getIconLocation(param1:String) : Rectangle
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:Rectangle = null;
         var _loc4_:* = param1;
         if("HTIE_EXT_GROUP" === _loc4_)
         {
            _loc3_ = _items["room_group_info"] as _SafeCls_5959;
         }
         if(_loc3_ != null && _loc3_.visible)
         {
            _loc2_ = new Rectangle();
            _loc3_.getGlobalRectangle(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getIcon(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = null;
         if(param1 == "HTIE_EXT_GROUP")
         {
            _loc2_ = _items["room_group_info"] as _SafeCls_5959;
         }
         return _loc2_;
      }
      
      public function get landingView() : Boolean
      {
         return _landingView;
      }
      
      public function set landingView(param1:Boolean) : void
      {
         _landingView = param1;
         refreshItemWindow();
      }
      
      public function set extraMargin(param1:int) : void
      {
         _extraMargin = param1;
         if(_SafeStr_6612)
         {
            _SafeStr_6612.x = _SafeStr_6612.desktop.width - _SafeStr_6612.width - 3 - extraMargin;
         }
      }
      
      public function get extraMargin() : int
      {
         return _extraMargin;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6612 = "_-72G"
 * @identifier _SafeStr_7177 = "_-L2F"
 */
