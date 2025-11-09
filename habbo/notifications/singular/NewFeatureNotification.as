package com.sulake.habbo.notifications.singular
{
   import _SafePkg_158._SafeCls_257;
   import _SafePkg_413._SafeCls_700;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.ColorConverter;
   
   public class NewFeatureNotification implements _SafeCls_47
   {
      
      private static const FEATURE_TYPE_NORMAL:String = "normal";
      
      private static const FEATURE_TYPE_PROMO:String = "promo";
      
      private static const BG_COLOR_NORMAL:String = "#686661";
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private var _window:_SafeCls_5986;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_2157:_SafeCls_52;
      
      private var _SafeStr_7787:ITextWindow;
      
      private var _key:String;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_2186:Boolean;
      
      private var _SafeStr_7246:_SafeCls_700;
      
      private var _notifications:HabboNotifications;
      
      private var _SafeStr_7546:String = "normal";
      
      private var _disposed:Boolean;
      
      public function NewFeatureNotification(param1:_SafeCls_55, param2:_SafeCls_4295, param3:IHabboToolbar, param4:_SafeCls_52, param5:HabboNotifications, param6:String)
      {
         super();
         if(!param1 || !param2)
         {
            return;
         }
         _key = param6;
         _toolbar = param3;
         _SafeStr_2157 = param4;
         _assets = param1;
         _windowManager = param2;
         _notifications = param5;
         _SafeStr_2186 = false;
         var _loc7_:String = getString("notifications.new_feature.expiry." + _key);
         if(_loc7_ != null && _loc7_.length > 0)
         {
            _SafeStr_7246 = new _SafeCls_700(onTime);
            param5.communication.addHabboConnectionMessageEvent(_SafeStr_7246);
            param5.communication.connection.send(new _SafeCls_257(_loc7_));
         }
         else
         {
            _SafeStr_2186 = true;
            init();
         }
      }
      
      private function onTime(param1:_SafeCls_700) : void
      {
         if(_disposed || _SafeStr_2186)
         {
            return;
         }
         var _loc2_:String = getString("notifications.new_feature.expiry." + _key);
         if(param1.getParser().timeStr == _loc2_)
         {
            _SafeStr_2186 = true;
            if(param1.getParser().secondsUntil > 0)
            {
               if(_SafeStr_7246 != null)
               {
                  _notifications.communication.removeHabboConnectionMessageEvent(_SafeStr_7246);
                  _SafeStr_7246 = null;
               }
               init();
            }
            else
            {
               dispose();
            }
         }
      }
      
      private function init() : void
      {
         _SafeStr_7546 = getString("notifications.new_feature.type." + _key);
         if(_SafeStr_7546 == null || _SafeStr_7546.length == 0)
         {
            _SafeStr_7546 = "normal";
         }
         var _loc1_:XmlAsset = _assets.getAssetByName(_SafeStr_7546 == "normal" ? "new_feature_notification_xml" : "new_feature_notification_" + _SafeStr_7546 + "_xml") as XmlAsset;
         if(_loc1_ == null)
         {
            return;
         }
         _window = _windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            return;
         }
         _window.procedure = eventHandler;
         _toolbar.extensionView.attachExtension("new_feature_" + _key,_window);
         if(_SafeStr_7546 == "normal")
         {
            _SafeStr_7787 = _window.findChildByName("cancel_link") as ITextWindow;
            var _loc2_:IRegionWindow = _window.findChildByName("cancel_link_region") as IRegionWindow;
         }
         else if(_SafeStr_7546 == "promo")
         {
            _SafeStr_7787 = _window.findChildByName("desc") as ITextWindow;
            _loc2_ = _window as IRegionWindow;
         }
         initLayout();
      }
      
      private function initLayout() : void
      {
         var _loc2_:* = 0;
         var _loc1_:String = getString("notifications.new_feature.image." + _key);
         var _loc3_:String = getString("notifications.new_feature.color." + _key);
         if(_loc3_ == "")
         {
            _loc3_ = "#686661";
         }
         var _loc8_:ITextWindow = _window.findChildByName("desc") as ITextWindow;
         _loc8_.text = _SafeStr_2157.getLocalization("notifications.new_feature." + _key + ".desc");
         var _loc5_:IStaticBitmapWrapperWindow = _window.findChildByName("static_bitmap") as IStaticBitmapWrapperWindow;
         _loc5_.assetUri = _loc1_;
         var _loc6_:uint = ColorConverter.hexToUint(_loc3_);
         var _loc7_:_SafeCls_5959 = _window.findChildByName("border");
         if(_loc7_ == null)
         {
            _loc7_ = _window;
         }
         _loc7_.color = _loc6_;
         var _loc4_:uint = uint(ColorConverter.rgbToHSL(_loc6_));
         var _loc9_:_SafeCls_5973 = _window.findChildByName("open_button") as _SafeCls_5973;
         if(_loc9_ != null)
         {
            _loc2_ = uint(255 - int((255 - (_loc4_ & 0xFF)) / 2) | _loc4_ & 0xFFFF00);
            _loc9_.color = ColorConverter.hslToRGB(_loc2_);
         }
      }
      
      private function getBoolean(param1:String) : Boolean
      {
         return (_toolbar as _SafeCls_54).getBoolean(param1);
      }
      
      private function getString(param1:String) : String
      {
         return (_toolbar as _SafeCls_54).getProperty(param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7246 != null)
         {
            _notifications.communication.removeHabboConnectionMessageEvent(_SafeStr_7246);
            _SafeStr_7246 = null;
         }
         if(_toolbar && _SafeStr_2186)
         {
            _toolbar.extensionView.detachExtension("new_feature_" + _key);
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _windowManager = null;
         _assets = null;
         _SafeStr_7787 = null;
         _toolbar = null;
         _notifications = null;
         _disposed = true;
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:String = null;
         var _loc3_:_SafeCls_5959 = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "open_button":
            case "main_region":
               _loc4_ = getString("notifications.new_feature.internal_link." + _key);
               (_toolbar as _SafeCls_54).context.createLinkEvent(_loc4_);
               _loc3_ = _window.findChildByName("cancel_link_region");
               if(_loc3_ != null && !_loc3_.visible)
               {
                  _loc3_.visible = true;
               }
               break;
            case "cancel_link_region":
            case "cancel_link":
               dispose();
               return;
         }
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_7787.textColor = 12247545;
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_7787.textColor = 16777215;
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
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_257 = "_-Q1W"
 * @identifier _SafeCls_700 = "_-M2S"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_7246 = "_-Pe"
 * @identifier _SafeStr_7546 = "_-Zr"
 * @identifier _SafeStr_7787 = "_-x1I"
 */
