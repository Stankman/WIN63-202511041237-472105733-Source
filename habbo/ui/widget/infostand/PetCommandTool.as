package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPetCommandMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class PetCommandTool
   {
      
      private static const STATUS_BAR_WIDTH:int = 162;
      
      private static const STATUS_BAR_HEIGHT:int = 16;
      
      private static const STATUS_BAR_HIGHLIGHT_HEIGHT:int = 4;
      
      private static const STATUS_BAR_BORDER_COLOR:uint = 14342874;
      
      private static const STATUS_BAR_BG_COLOR:uint = 3815994;
      
      private static const STATUS_BAR_SKILL_HIGHLIGHT_COLOR:uint = 10513106;
      
      private static const STATUS_BAR_SKILL_CONTENT_COLOR:uint = 8734654;
      
      private static const STATE_SKILL:String = "skill";
      
      private static const PET_TYPE_HORSE:int = 15;
      
      private static const DEFAULT_LOCATION:Point = new Point(100,70);
      
      private var _SafeStr_6541:InfoStandWidget;
      
      private var _SafeStr_6582:_SafeCls_6138;
      
      private var _SafeStr_9424:_SafeCls_5959;
      
      private var _SafeStr_2408:_SafeCls_58;
      
      private var _SafeStr_7695:int;
      
      private var _currentPetName:String;
      
      private var _SafeStr_7147:Timer;
      
      private const BUTTONS_DISABLED_MS:int = 1100;
      
      public function PetCommandTool(param1:InfoStandWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2408 = new _SafeCls_58();
         _SafeStr_7147 = new Timer(1100);
         _SafeStr_7147.addEventListener("timer",onButtonDisableTimeout);
      }
      
      public static function hideChildren(param1:_SafeCls_5986) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            param1.getChildAt(_loc2_).visible = false;
            _loc2_++;
         }
      }
      
      public static function getLowestPoint(param1:_SafeCls_5986) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_5959 = null;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible)
            {
               var _loc3_:int = Math.max(0,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return 0;
      }
      
      private static function createPercentageBar(param1:int, param2:int, param3:uint, param4:uint) : BitmapData
      {
         param2 = Math.max(param2,1);
         param1 = Math.max(param1,0);
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc10_:Number = param1 / param2;
         var _loc7_:BitmapData = new BitmapData(162,16,false);
         _loc7_.fillRect(new Rectangle(0,0,_loc7_.width,_loc7_.height),14342874);
         var _loc8_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2);
         _loc7_.fillRect(_loc8_,3815994);
         var _loc6_:Rectangle = new Rectangle(1,1 + 4,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2 - 4);
         _loc6_.width = _loc10_ * _loc6_.width;
         _loc7_.fillRect(_loc6_,param3);
         var _loc5_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,4);
         _loc5_.width = _loc10_ * _loc5_.width;
         _loc7_.fillRect(_loc5_,param4);
         return _loc7_;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7147)
         {
            _SafeStr_7147.stop();
            _SafeStr_7147 = null;
         }
         if(_SafeStr_6541)
         {
            _SafeStr_6541 = null;
         }
         if(_SafeStr_6582)
         {
            _SafeStr_6582.dispose();
         }
         _SafeStr_6582 = null;
      }
      
      public function getPetId() : int
      {
         return _SafeStr_7695;
      }
      
      public function isVisible() : Boolean
      {
         if(_SafeStr_6582 == null)
         {
            return false;
         }
         return _SafeStr_6582.visible;
      }
      
      public function showCommandToolForPet(param1:int, param2:String, param3:BitmapData, param4:int, param5:int, param6:Number, param7:int, param8:Array) : void
      {
         if(_SafeStr_6582 == null)
         {
            return;
         }
         updateStateElement("skill",(param5 + param6) * 100,param7 * 100,8734654,10513106,param4);
         if(_SafeStr_7695 == param1)
         {
            return;
         }
         _SafeStr_7695 = param1;
         _currentPetName = param2;
         var _loc10_:ITextWindow = _SafeStr_6582.findChildByName("pet_name") as ITextWindow;
         if(_loc10_ != null)
         {
            _loc10_.text = param2;
         }
         updatePetImage(param3);
         var _loc9_:CommandConfiguration = _SafeStr_2408.getValue(param1) as CommandConfiguration;
         if(_loc9_ == null)
         {
            disableAllButtons();
            requestEnabledCommands(_SafeStr_7695);
         }
         else
         {
            updateCommandButtonsViewState(_loc9_);
         }
      }
      
      public function updatePetImage(param1:BitmapData) : void
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Point = null;
         var _loc3_:_SafeCls_6139 = _SafeStr_6582.findChildByName("avatar_image") as _SafeCls_6139;
         if(_loc3_ != null)
         {
            if(param1 != null)
            {
               _loc2_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
               _loc4_ = new Point(0,0);
               _loc4_.x = Math.round((_loc3_.width - param1.width) / 2);
               _loc4_.y = Math.round((_loc3_.height - param1.height) / 2);
               _loc2_.copyPixels(param1,param1.rect,_loc4_);
               _loc3_.bitmap = _loc2_;
            }
            else
            {
               _loc3_.bitmap = null;
            }
            _loc3_.invalidate();
         }
      }
      
      private function onButtonDisableTimeout(param1:TimerEvent) : void
      {
         var _loc2_:CommandConfiguration = _SafeStr_2408.getValue(_SafeStr_7695) as CommandConfiguration;
         updateCommandButtonsViewState(_loc2_);
         _SafeStr_7147.stop();
      }
      
      public function setEnabledCommands(param1:int, param2:CommandConfiguration) : void
      {
         _SafeStr_2408.remove(param1);
         _SafeStr_2408.add(param1,param2);
         if(param1 != _SafeStr_7695)
         {
            return;
         }
         updateCommandButtonsViewState(param2);
         _SafeStr_7147.stop();
      }
      
      public function showWindow(param1:Boolean) : void
      {
         if(param1)
         {
            if(_SafeStr_6582 == null)
            {
               createCommandWindow();
            }
            _SafeStr_6582.visible = true;
         }
         else if(_SafeStr_6582 != null)
         {
            _SafeStr_6582.visible = false;
         }
         _SafeStr_7147.stop();
      }
      
      private function requestEnabledCommands(param1:int) : void
      {
         var _loc2_:RoomWidgetPetCommandMessage = new RoomWidgetPetCommandMessage("RWPCM_REQUEST_PET_COMMANDS",param1);
         _SafeStr_6541.messageListener.processWidgetMessage(_loc2_);
      }
      
      private function createCommandWindow() : void
      {
         var _loc3_:XmlAsset = _SafeStr_6541.assets.getAssetByName("pet_commands") as XmlAsset;
         _SafeStr_6582 = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_6138;
         if(_SafeStr_6582 == null)
         {
            throw new Error("Failed to construct command window from XML!");
         }
         _SafeStr_6582.context.getDesktopWindow().addEventListener("WE_RESIZED",onWindowDesktopResized);
         _SafeStr_9424 = _SafeCls_5986(_SafeStr_6582.findChildByName("commands_container")).removeChildAt(0);
         var _loc1_:_SafeCls_5959 = _SafeStr_6582.findChildByName("header_button_close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onCommandWindowClose);
         }
         var _loc5_:_SafeCls_5959 = _SafeStr_6582.findChildByName("description_link");
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onCommandWindowDescriptionLink);
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6582.findChildByName("avatar_image");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onCommandWindowAvatarImageClick);
         }
         var _loc6_:_SafeCls_6139 = _SafeStr_6582.findChildByName("status_skill_icon") as _SafeCls_6139;
         if(_loc6_ != null)
         {
            var _loc7_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("icon_pet_skill") as BitmapDataAsset;
            var _loc4_:BitmapData = _loc7_.content as BitmapData;
            _loc6_.bitmap = null.clone();
         }
         _SafeStr_6582.position = DEFAULT_LOCATION;
      }
      
      private function updateCommandButtonsViewState(param1:CommandConfiguration) : void
      {
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_5973 = null;
         var _loc10_:int = 0;
         if(_SafeStr_6582 == null)
         {
            return;
         }
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_6582.findChildByName("commands_container"));
         hideChildren(_loc6_);
         var _loc8_:Array = param1.allCommandIds;
         var _loc9_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc8_.length)
         {
            _loc3_ = _loc6_.getChildAt(_loc7_) as _SafeCls_5973;
            if(_loc3_ == null)
            {
               _loc3_ = _SafeStr_9424.clone() as _SafeCls_5973;
               _loc3_.addEventListener("WME_CLICK",onTrainButtonMouseClick);
               _loc6_.addChild(_loc3_);
            }
            _loc3_.visible = true;
            _loc10_ = int(_loc8_[_loc7_]);
            _loc3_.id = _loc10_;
            _loc3_.caption = _SafeStr_6541.localizations.getLocalization("pet.command." + _loc10_);
            if(param1.isEnabled(_loc10_))
            {
               _loc3_.enable();
            }
            else
            {
               _loc3_.disable();
            }
            _loc3_.y = _loc9_;
            if(_loc7_ % 2 == 1)
            {
               _loc9_ += 25;
               _loc3_.x = 86;
            }
            else
            {
               _loc3_.x = 0;
            }
            _loc7_++;
         }
         var _loc4_:Boolean = Boolean(_SafeStr_6541.config.getBoolean("pet.enhancements.enabled"));
         var _loc5_:int = _loc4_ ? 180 : 160;
         _loc6_.height = getLowestPoint(_loc6_);
         _SafeStr_6582.height = _loc6_.height + _loc5_;
         _SafeStr_7147.stop();
      }
      
      private function disableAllButtons() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_5973 = null;
         if(_SafeStr_6582 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_6582.findChildByName("commands_container"));
         _loc3_ = 0;
         while(_loc3_ < _loc2_.numChildren)
         {
            _loc1_ = _SafeCls_5973(_loc2_.getChildAt(_loc3_));
            _loc1_.disable();
            _loc3_++;
         }
      }
      
      private function onCommandWindowClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_6582.visible = false;
      }
      
      private function onCommandWindowDescriptionLink(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.windowManager.openHelpPage("help/pets/training");
      }
      
      private function onCommandWindowAvatarImageClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetUserActionMessage("RWUAM_REQUEST_PET_UPDATE",_SafeStr_7695));
      }
      
      private function onTrainButtonMouseClick(param1:WindowMouseEvent) : void
      {
         var _loc6_:_SafeCls_5959 = param1.target;
         var _loc5_:int = _loc6_.id;
         var _loc3_:String = "pet.command." + _loc5_;
         var _loc2_:String = _SafeStr_6541.localizations.getLocalization(_loc3_);
         var _loc4_:RoomWidgetPetCommandMessage = new RoomWidgetPetCommandMessage("RWPCM_PET_COMMAND",_SafeStr_7695,_currentPetName + " " + _loc2_);
         _SafeStr_6541.messageListener.processWidgetMessage(_loc4_);
         disableAllButtons();
         _SafeStr_7147.start();
      }
      
      private function onWindowDesktopResized(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         var _loc3_:Rectangle = null;
         if(_SafeStr_6582 && !_SafeStr_6582.disposed)
         {
            _loc2_ = param1.window;
            _loc3_ = new Rectangle();
            _SafeStr_6582.getGlobalRectangle(_loc3_);
            if(_loc3_.x > _loc2_.width)
            {
               _SafeStr_6582.x = _loc2_.width - _SafeStr_6582.width;
               _SafeStr_6582.getGlobalRectangle(_loc3_);
            }
            if(_loc3_.x + _loc3_.width <= 0)
            {
               _SafeStr_6582.x = 0;
               _SafeStr_6582.getGlobalRectangle(_loc3_);
            }
            if(_loc3_.y > _loc2_.height)
            {
               _SafeStr_6582.y = 0;
               _SafeStr_6582.getGlobalRectangle(_loc3_);
            }
            if(_loc3_.y + _loc3_.height <= 0)
            {
               _SafeStr_6582.y = 0;
               _SafeStr_6582.getGlobalRectangle(_loc3_);
            }
         }
      }
      
      private function updateStateElement(param1:String, param2:int, param3:int, param4:uint, param5:uint, param6:int) : void
      {
         var _loc8_:BitmapData = null;
         if(_SafeStr_6582 == null)
         {
            return;
         }
         var _loc7_:_SafeCls_5986 = _SafeStr_6582.findChildByName("status_" + param1 + "_container") as _SafeCls_5986;
         if(_loc7_ == null)
         {
            return;
         }
         _loc7_.visible = _SafeStr_6541.config.getBoolean("pet.enhancements.enabled") && param6 == 15;
         var _loc10_:ITextWindow = _loc7_.findChildByName("status_" + param1 + "_value_text") as ITextWindow;
         if(_loc10_ != null)
         {
            _loc10_.text = param2 + "/" + param3;
         }
         var _loc11_:ITextWindow = _loc7_.findChildByName("status_" + param1 + "_text") as ITextWindow;
         if(_loc11_ != null)
         {
            _loc11_.caption = "${infostand.pet.text.skill.next." + param6 + "}";
         }
         var _loc9_:_SafeCls_6139 = _loc7_.findChildByName("status_" + param1 + "_bitmap") as _SafeCls_6139;
         if(_loc9_ != null)
         {
            _loc8_ = createPercentageBar(param2,param3,param4,param5);
            if(_loc8_ != null)
            {
               _loc9_.bitmap = _loc8_;
               _loc9_.width = _loc8_.width;
               _loc9_.height = _loc8_.height;
               _loc9_.invalidate();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2408 = "_-h1W"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6582 = "_-qe"
 * @identifier _SafeStr_7147 = "_-d"
 * @identifier _SafeStr_7695 = "_-P14"
 * @identifier _SafeStr_9424 = "_-rt"
 */
