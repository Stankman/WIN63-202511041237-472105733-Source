package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import _SafePkg_852._SafeCls_851;
   import _SafePkg_250._SafeCls_249;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.room.object.IRoomObject;
   
   public class PurchasableClothingConfirmationView implements _SafeCls_47
   {
      
      private static const PRODUCT_PAGE_UKNOWN:int = -1;
      
      private static const PRODUCT_PAGE_CLOTHING:int = 0;
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10289:String = "save_button";
      
      private static const _SafeStr_10362:String = "cancel_text";
      
      private static const _SafeStr_10260:String = "ok_button";
      
      private static const _SafeStr_11024:String = "avatar_preview";
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_6541:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_8435:int = -1;
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      private var _newFigureString:String;
      
      public function PurchasableClothingConfirmationView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_6541.assets;
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function open(param1:int) : void
      {
         var _loc5_:int = _SafeStr_6541.handler.roomSession.roomId;
         var _loc6_:IRoomObject = _SafeStr_6541.handler.roomEngine.getRoomObject(_loc5_,param1,10);
         if(_loc6_ != null)
         {
            _SafeStr_6987 = _SafeStr_6541.handler.getFurniData(_loc6_);
            _SafeStr_8435 = _loc6_.getId();
            var _loc3_:int = -1;
            var _loc2_:Vector.<int> = new Vector.<int>(0);
            switch(_SafeStr_6987.category - 23)
            {
               case 0:
                  _loc3_ = 0;
                  var _loc7_:Array = _SafeStr_6987.customParams.split(",");
                  var _loc9_:int = 0;
                  var _loc8_:* = null;
                  while(§§hasnext(_loc8_,_loc9_))
                  {
                     var _loc4_:String = §§nextvalue(_loc9_,_loc8_);
                     if(_SafeStr_6541.handler.container.avatarRenderManager.isValidFigureSetForGender(parseInt(_loc4_),_SafeStr_6541.handler.container.sessionDataManager.gender))
                     {
                        _loc2_.push(parseInt(_loc4_));
                     }
                  }
                  break;
               default:
                  _SafeCls_48.log("[PurchasableClothingConfirmationView.open()] Unsupported furniture category: " + _SafeStr_6987.category);
            }
            _newFigureString = _SafeStr_6541.handler.container.avatarRenderManager.getFigureStringWithFigureIds(_SafeStr_6541.handler.container.sessionDataManager.figure,_SafeStr_6541.handler.container.sessionDataManager.gender,_loc2_);
            if(_SafeStr_6541.handler.container.inventory.hasBoundFigureSetFurniture(_SafeStr_6987.className))
            {
               _SafeStr_6541.handler.container.connection.send(new _SafeCls_851(_newFigureString,_SafeStr_6541.handler.container.sessionDataManager.gender));
            }
            else
            {
               setWindowContent(_loc3_);
               _window.visible = true;
            }
            return;
         }
      }
      
      private function setWindowContent(param1:int) : void
      {
         var _loc3_:String = null;
         _SafeStr_6541.localizations.registerParameter("useproduct.widget.title.bind_clothing","name",_SafeStr_6987.localizedName);
         if(!_window)
         {
            _loc3_ = "use_product_widget_frame_plant_seed_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc3_).content as XML) as _SafeCls_5986;
            addClickListener("header_button_close");
            _window.center();
         }
         _window.caption = "${useproduct.widget.title.bind_clothing}";
         _SafeStr_6541.localizations.registerParameter("useproduct.widget.text.bind_clothing","productName",_SafeStr_6987.localizedName);
         var _loc2_:_SafeCls_6138 = _window as _SafeCls_6138;
         _loc2_.content.removeChildAt(0);
         var _loc4_:_SafeCls_5986 = createWindow(param1);
         _loc2_.content.addChild(_loc4_);
         switch(param1)
         {
            case 0:
               addClickListener("save_button");
               addClickListener("cancel_text");
               refreshAvatar();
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
               _loc2_ = _assets.getAssetByName("use_product_controller_purchasable_clothing_xml");
               return _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
            default:
               throw new Error("Invalid type for view content creation: " + param1);
         }
      }
      
      private function refreshAvatar() : void
      {
         var _loc1_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("avatar_preview"));
         var _loc2_:_SafeCls_6167 = _SafeCls_6167(_loc1_.widget);
         _loc2_.figure = _newFigureString;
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
               _SafeStr_6541.handler.container.connection.send(new _SafeCls_249(_SafeStr_8435));
               _SafeStr_6541.handler.container.connection.send(new _SafeCls_851(_newFigureString,_SafeStr_6541.handler.container.sessionDataManager.gender));
               close();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_249 = "_-k1Y"
 * @identifier _SafeCls_851 = "_-92u"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_250 = "_-u1l"
 * @identifier _SafePkg_852 = "_-Z8"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_8435 = "_-a1l"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10289 = "_-M1x"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10362 = "_-51C"
 * @identifier _SafeStr_11024 = "_-8J"
 */
