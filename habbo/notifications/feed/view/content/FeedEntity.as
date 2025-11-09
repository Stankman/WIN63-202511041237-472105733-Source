package com.sulake.habbo.notifications.feed.view.content
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications.feed.NotificationController;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.net.URLRequest;
   
   public class FeedEntity implements _SafeCls_6234
   {
      
      public static var _SafeStr_8092:_SafeCls_5986;
      
      public static var _SafeStr_8771:_SafeCls_52;
      
      public static var ASSETS:_SafeCls_55;
      
      public static var FEED_CONTROLLER:NotificationController;
      
      protected static const LIST:String = "content_list";
      
      protected static const TITLE:String = "title";
      
      protected static const MESSAGE:String = "message";
      
      protected static const TIME:String = "time";
      
      protected static const ICON:String = "icon";
      
      protected static const DECORATION:String = "decoration";
      
      protected static const ACTION_BUTTON:String = "action_button";
      
      protected static const UNIT_MINUTES:String = "minutes";
      
      protected static const UNIT_HOURS:String = "hours";
      
      protected static const _SafeStr_10273:String = "days";
      
      private static const BUTTON_HEIGHT:int = 25;
      
      private static const _SafeStr_8334:Vector.<FeedEntity> = new Vector.<FeedEntity>();
      
      protected var _window:_SafeCls_5986;
      
      protected var _disposed:Boolean = false;
      
      protected var _SafeStr_6627:Boolean = false;
      
      protected var _SafeStr_2485:int = -1;
      
      protected var _SafeStr_9095:int;
      
      protected var _iconFilePath:String;
      
      protected var _decorationFilePath:String;
      
      protected var _SafeStr_9295:String;
      
      public function FeedEntity()
      {
         super();
         _window = _SafeStr_8092.clone() as _SafeCls_5986;
      }
      
      public static function assignHandles(param1:_SafeCls_4295, param2:_SafeCls_55, param3:_SafeCls_52, param4:NotificationController) : void
      {
         _SafeStr_8092 = param1.buildFromXML(param2.getAssetByName("feed_entity_xml").content as XML) as _SafeCls_5986;
         ASSETS = param2;
         _SafeStr_8771 = param3;
         FEED_CONTROLLER = param4;
      }
      
      public static function removeHandles() : void
      {
         if(_SafeStr_8092)
         {
            _SafeStr_8092.dispose();
            _SafeStr_8092 = null;
         }
         ASSETS = null;
         _SafeStr_8771 = null;
         FEED_CONTROLLER = null;
      }
      
      public static function allocate() : FeedEntity
      {
         var _loc1_:FeedEntity = _SafeStr_8334.length > 0 ? _SafeStr_8334.pop() : new FeedEntity();
         _loc1_._SafeStr_6627 = false;
         return _loc1_;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function set title(param1:String) : void
      {
         _window.findChildByName("title").caption = param1 ? param1 : "";
      }
      
      public function get title() : String
      {
         return _window ? _window.findChildByName("title").caption : null;
      }
      
      public function set message(param1:String) : void
      {
         _window.findChildByName("message").caption = param1 ? param1 : "";
      }
      
      public function get message() : String
      {
         return _window ? _window.findChildByName("message").caption : null;
      }
      
      public function setButton(param1:String, param2:String) : void
      {
         if(!_window)
         {
            return;
         }
         _SafeStr_9295 = param1;
         var _loc3_:_SafeCls_5973 = _window.findChildByName("action_button") as _SafeCls_5973;
         if(_SafeStr_9295 == null)
         {
            _loc3_.height = 0;
         }
         else
         {
            _loc3_.height = 25;
            _loc3_.caption = param2;
            _loc3_.addEventListener("WME_CLICK",onActionButton);
         }
      }
      
      public function set iconFilePath(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1 != _iconFilePath)
         {
            _iconFilePath = param1;
            var _loc2_:IAsset = ASSETS.getAssetByName(param1);
            loadImageUrl(param1);
         }
      }
      
      public function set decorationFilePath(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1 != _decorationFilePath)
         {
            _decorationFilePath = param1;
            var _loc2_:IAsset = ASSETS.getAssetByName(param1);
            loadImageUrl(param1);
         }
      }
      
      public function set icon(param1:BitmapData) : void
      {
         if(disposed || !_window)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("icon") as _SafeCls_6139;
         updateImage(_loc2_,param1);
         _iconFilePath = null;
      }
      
      public function set decoration(param1:BitmapData) : void
      {
         if(disposed || !_window)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("decoration") as _SafeCls_6139;
         updateImage(_loc2_,param1);
         _decorationFilePath = null;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get recycled() : Boolean
      {
         return _SafeStr_6627;
      }
      
      public function set minutesElapsed(param1:int) : void
      {
         var _loc4_:ITextWindow = _window.findChildByName("time") as ITextWindow;
         if(param1 < 0)
         {
            _loc4_.height = 0;
            return;
         }
         _SafeStr_9095 = param1;
         var _loc3_:String = "minutes";
         if(_SafeStr_9095 >= 1440)
         {
            _loc3_ = "days";
            param1 /= 1440;
         }
         else if(_SafeStr_9095 >= 60)
         {
            _loc3_ = "hours";
            param1 /= 60;
         }
         var _loc2_:ILocalization = _SafeStr_8771.getLocalizationRaw("friendbar.stream." + _loc3_ + ".ago");
         _loc4_.caption = _loc2_ ? _loc2_.raw.replace("%value%",String(param1)) : "...?";
      }
      
      public function get minutesElapsed() : int
      {
         return _SafeStr_9095;
      }
      
      public function updateContainerSize() : void
      {
         if(!_window || disposed)
         {
            return;
         }
         var _loc2_:IItemListWindow = _window.findChildByName("content_list") as IItemListWindow;
         var _loc1_:_SafeCls_5959 = _loc2_.getListItemAt(_loc2_.numListItems - 1) as _SafeCls_5959;
         _loc2_.height = _loc1_ ? _loc1_.y + _loc1_.height : 0;
      }
      
      public function recycle() : void
      {
         if(!_SafeStr_6627)
         {
            if(!_disposed)
            {
               _window.parent = null;
               _SafeCls_6139(_window.findChildByName("decoration")).bitmap = null;
               _SafeCls_6139(_window.findChildByName("icon")).bitmap = null;
               (_window.findChildByName("action_button") as _SafeCls_5973).removeEventListener("WME_CLICK",onActionButton);
               _decorationFilePath = null;
               _SafeStr_6627 = true;
               _SafeStr_8334.push(this);
            }
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            if(_SafeStr_6627)
            {
               _SafeStr_8334.splice(_SafeStr_8334.indexOf(this),1);
               _SafeStr_6627 = false;
            }
            _disposed = true;
         }
      }
      
      protected function onActionButton(param1:WindowMouseEvent) : void
      {
         FEED_CONTROLLER.executeAction(_SafeStr_9295);
      }
      
      private function updateImage(param1:_SafeCls_6139, param2:BitmapData) : void
      {
         if(param2 == null)
         {
            param1.bitmap = null;
            param1.height = 0;
            return;
         }
         var _loc4_:Number = param1.x + param1.width / 2;
         var _loc3_:Number = param1.y + param1.height / 2;
         param1.bitmap = param2;
         param1.x = _loc4_ - param2.width / 2;
         param1.y = _loc3_ - param2.height / 2;
         param1.width = param2.width;
         param1.height = param2.height;
      }
      
      private function loadImageUrl(param1:String) : void
      {
         var _loc2_:AssetLoaderStruct = ASSETS.loadAssetFromFile(param1,new URLRequest(param1));
         _loc2_.addEventListener("AssetLoaderEventComplete",onImageFileLoaded);
         _loc2_.addEventListener("AssetLoaderEventError",onImageFileLoaded);
      }
      
      private function onImageFileLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = null;
         var _loc3_:IAsset = null;
         if(param1.type == "AssetLoaderEventComplete")
         {
            _loc2_ = param1.target as AssetLoaderStruct;
            if(_loc2_.assetName == _decorationFilePath)
            {
               _loc3_ = ASSETS.getAssetByName(_decorationFilePath);
               if(_loc3_)
               {
                  decoration = _loc3_.content as BitmapData;
               }
            }
            else if(_loc2_.assetName == _iconFilePath)
            {
               _loc3_ = ASSETS.getAssetByName(_iconFilePath);
               if(_loc3_)
               {
                  icon = _loc3_.content as BitmapData;
               }
            }
            updateContainerSize();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6234 = "_-ON"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_8092 = "_-Y1w"
 * @identifier _SafeStr_8334 = "_-Ov"
 * @identifier _SafeStr_8771 = "_-O8"
 * @identifier _SafeStr_9095 = "_-52Y"
 * @identifier _SafeStr_9295 = "_-rg"
 * @identifier _SafeStr_10273 = "_-Zq"
 */
