package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUseProductMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class MonsterPlantSeedConfirmationView implements _SafeCls_47, _SafeCls_5993
   {
      
      private static const PRODUCT_PAGE_UKNOWN:int = -1;
      
      private static const PRODUCT_PAGE_SEED:int = 0;
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10289:String = "save_button";
      
      private static const _SafeStr_10362:String = "cancel_text";
      
      private static const _SafeStr_10260:String = "ok_button";
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_6541:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_8435:int = -1;
      
      private var _SafeStr_8735:int;
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      public function MonsterPlantSeedConfirmationView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_6541.assets;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_2472 = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_6987 = null;
      }
      
      public function open(param1:int) : void
      {
         var _loc3_:int = _SafeStr_6541.handler.roomSession.roomId;
         var _loc4_:IRoomObject = _SafeStr_6541.handler.roomEngine.getRoomObject(_loc3_,param1,10);
         if(_loc4_ != null)
         {
            _SafeStr_6987 = _SafeStr_6541.handler.getFurniData(_loc4_);
            _SafeStr_8435 = _loc4_.getId();
         }
         var _loc2_:int = -1;
         switch(_SafeStr_6987.category - 19)
         {
            case 0:
               _loc2_ = 0;
               break;
            default:
               _SafeCls_48.log("[PlantSeedConfirmationView.open()] Unsupported furniture category: " + _SafeStr_6987.category);
         }
         setWindowContent(_loc2_);
         _window.visible = true;
      }
      
      private function setWindowContent(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:BitmapData = new BitmapData(10,10);
         _SafeStr_6541.localizations.registerParameter("useproduct.widget.title.plant_seed","name",_SafeStr_6987.localizedName);
         if(!_window)
         {
            _loc4_ = "use_product_widget_frame_plant_seed_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc4_).content as XML) as _SafeCls_5986;
            addClickListener("header_button_close");
            _window.center();
         }
         _SafeStr_6541.localizations.registerParameter("useproduct.widget.text.plant_seed","productName",_SafeStr_6987.localizedName);
         var _loc2_:_SafeCls_6138 = _window as _SafeCls_6138;
         _loc2_.content.removeChildAt(0);
         var _loc5_:_SafeCls_5986 = createWindow(param1);
         _loc2_.content.addChild(_loc5_);
         switch(param1)
         {
            case 0:
               addClickListener("save_button");
               addClickListener("cancel_text");
               _loc3_ = resolvePreviewImage(_SafeStr_6987);
               updatePreviewImage(_loc3_);
               _window.invalidate();
               return;
            default:
               throw new Error("Invalid type for use product confirmation content apply: " + param1);
         }
      }
      
      private function createWindow(param1:int) : _SafeCls_5986
      {
         var _loc2_:IAsset = null;
         var _loc3_:* = null;
         switch(param1)
         {
            case 0:
               _loc2_ = _assets.getAssetByName("use_product_controller_plant_seed_xml");
               return _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
            default:
               throw new Error("Invalid type for view content creation: " + param1);
         }
      }
      
      private function resolvePreviewImage(param1:_SafeCls_5982) : BitmapData
      {
         var _loc3_:_SafeCls_6123 = null;
         if(!param1)
         {
            return null;
         }
         var _loc2_:Array = param1.customParams.split(" ");
         switch(param1.category - 19)
         {
            case 0:
               _loc3_ = _SafeStr_6541.handler.roomEngine.getFurnitureImage(_SafeStr_6987.id,new Vector3d(90,0,0),64,this,0,"",-1,-1,null);
               break;
            default:
               _SafeCls_48.log("[PlantSeedConfirmationView] Unsupported furniture category: " + param1.category);
         }
         if(_loc3_ != null)
         {
            _SafeStr_8735 = _loc3_.id;
            var _loc4_:BitmapData = _loc3_.data;
         }
         return null;
      }
      
      private function updatePreviewImage(param1:BitmapData) : void
      {
         if(!_window || !param1)
         {
            return;
         }
         setPreviewImage("preview_image_bg");
         setPreviewImage("preview_image");
      }
      
      private function setPreviewImage(param1:String) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName(param1) as _SafeCls_6139;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:BitmapDataAsset = _assets.getAssetByName(_loc2_.bitmapAssetName) as BitmapDataAsset;
         if(_loc3_ == null)
         {
            return;
         }
         _loc2_.disposesBitmap = false;
         _loc2_.bitmap = _loc3_.content as BitmapData;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",onMouseClick);
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_text":
            case "ok_button":
               close();
               break;
            case "save_button":
               var _loc2_:RoomWidgetMessage = new RoomWidgetUseProductMessage("RWUPM_MONSTERPLANT_SEED",_SafeStr_8435);
               close();
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_8735 == param1)
         {
            updatePreviewImage(param2);
            _SafeStr_8735 = 0;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_8435 = "_-a1l"
 * @identifier _SafeStr_8735 = "_-Q1m"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10289 = "_-M1x"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10362 = "_-51C"
 */
