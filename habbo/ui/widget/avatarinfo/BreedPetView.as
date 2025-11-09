package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.events.UseProductItem;
   
   public class BreedPetView extends AvatarContextInfoButtonView
   {
      
      private static const MODE_NORMAL:int = 0;
      
      private var _SafeStr_3705:int;
      
      private var _SafeStr_7079:UseProductItem;
      
      private var _SafeStr_3060:Boolean;
      
      public function BreedPetView(param1:AvatarInfoWidget)
      {
         super(param1);
         _SafeStr_6705 = false;
      }
      
      public static function setup(param1:BreedPetView, param2:int, param3:String, param4:int, param5:int, param6:UseProductItem, param7:Boolean) : void
      {
         param1._SafeStr_7079 = param6;
         param1._SafeStr_3060 = param7;
         AvatarContextInfoButtonView.setup(param1,param2,param3,param4,param5,false);
      }
      
      public function get objectId() : int
      {
         return _SafeStr_7079.id;
      }
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_7079.requestRoomObjectId;
      }
      
      override public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WME_OVER",onMouseHoverEvent);
            _window.removeEventListener("WME_OUT",onMouseHoverEvent);
         }
         if(_SafeStr_7079)
         {
            _SafeStr_7079.dispose();
         }
         _SafeStr_7079 = null;
         super.dispose();
      }
      
      private function resolveMode() : void
      {
         var _loc1_:int = widget.handler.roomSession.roomId;
         _SafeStr_3705 = 0;
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         resolveMode();
         if(_SafeStr_6927)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(!_window)
            {
               _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("breed_pet_menu")).content as XML;
               _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
               if(!_window)
               {
                  return;
               }
               _window.addEventListener("WME_OVER",onMouseHoverEvent);
               _window.addEventListener("WME_OUT",onMouseHoverEvent);
               _window.findChildByName("minimize").addEventListener("WME_CLICK",onMinimize);
               _window.findChildByName("minimize").addEventListener("WME_OVER",onMinimizeHover);
               _window.findChildByName("minimize").addEventListener("WME_OUT",onMinimizeHover);
            }
            _SafeStr_6556 = _window.findChildByName("buttons") as IItemListWindow;
            _SafeStr_6556.procedure = buttonEventProc;
            _window.findChildByName("name").caption = _userName;
            _window.visible = false;
            activeView = _window;
            updateButtons();
         }
      }
      
      public function updateButtons() : void
      {
         var _loc2_:int = 0;
         if(!_window || !_SafeStr_6556)
         {
            return;
         }
         _SafeStr_6556.autoArrangeItems = false;
         var _loc1_:int = _SafeStr_6556.numListItems;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _SafeStr_6556.getListItemAt(_loc2_).visible = false;
            _loc2_++;
         }
         switch(_SafeStr_3705)
         {
            case 0:
               if(_SafeStr_3060)
               {
                  showButton("breed");
               }
         }
         _SafeStr_6556.autoArrangeItems = true;
         _SafeStr_6556.visible = true;
      }
      
      override protected function buttonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               _loc3_ = true;
               var _loc5_:* = param2.parent.name;
               if("breed" === _loc5_)
               {
                  widget.showBreedMonsterPlantsConfirmationView(_SafeStr_7079.requestRoomObjectId,_SafeStr_7079.targetRoomObjectId,false);
               }
            }
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            widget.removeBreedPetViews();
         }
      }
      
      private function changeMode(param1:int) : void
      {
         _SafeStr_3705 = param1;
         updateButtons();
      }
      
      private function get widget() : AvatarInfoWidget
      {
         return _SafeStr_6541 as AvatarInfoWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_3060 = "_-51H"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6705 = "_-u15"
 * @identifier _SafeStr_6927 = "_-v1S"
 * @identifier _SafeStr_7079 = "_-22G"
 */
