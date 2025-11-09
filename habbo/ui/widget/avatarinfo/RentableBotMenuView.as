package com.sulake.habbo.ui.widget.avatarinfo
{
   import _SafePkg_564._SafeCls_1103;
   import _SafePkg_184._SafeCls_409;
   import _SafePkg_1689._SafeCls_2060;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RentableBotMenuView extends AvatarContextInfoButtonView
   {
      
      protected var _SafeStr_2158:_SafeCls_6236;
      
      public function RentableBotMenuView(param1:AvatarInfoWidget)
      {
         super(param1);
         _SafeStr_6705 = false;
      }
      
      public static function setup(param1:RentableBotMenuView, param2:int, param3:String, param4:int, param5:int, param6:_SafeCls_6236) : void
      {
         param1._SafeStr_2158 = param6;
         AvatarContextInfoButtonView.setup(param1,param2,param3,param4,param5,false);
      }
      
      override public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WME_OVER",onMouseHoverEvent);
            _window.removeEventListener("WME_OUT",onMouseHoverEvent);
         }
         _SafeStr_2158 = null;
         super.dispose();
      }
      
      protected function updateButtons() : void
      {
         var _loc6_:int = 0;
         if(!_window || !_SafeStr_2158)
         {
            return;
         }
         var _loc2_:IItemListWindow = _window.findChildByName("buttons") as IItemListWindow;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = _SafeStr_6556.getListItemByName("link_template") as _SafeCls_5986;
         var _loc1_:_SafeCls_5986 = _SafeStr_6556.getListItemByName("nux_proceed_1") as _SafeCls_5986;
         _loc2_.procedure = buttonEventProc;
         _loc2_.autoArrangeItems = false;
         var _loc5_:int = _loc2_.numListItems;
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc2_.getListItemAt(_loc6_).visible = false;
            _loc6_++;
         }
         var _loc7_:Boolean = _SafeStr_2158.amIOwner || _SafeStr_2158.amIAnyRoomController;
         showButton("pick",!_SafeStr_2158.botSkills ? _loc7_ : _SafeStr_2158.botSkills.indexOf(12) == -1 && _loc7_);
         if(_SafeStr_2158.botSkills)
         {
            showButton("donate_to_all",_SafeStr_2158.botSkills.indexOf(25) != -1);
            showButton("donate_to_user",_SafeStr_2158.botSkills.indexOf(24) != -1);
            if(_SafeStr_2158.amIOwner)
            {
               showButton("change_bot_name",_SafeStr_2158.botSkills.indexOf(5) != -1);
               showButton("dress_up",_SafeStr_2158.botSkills.indexOf(1) != -1);
               showButton("random_walk",_SafeStr_2158.botSkills.indexOf(3) != -1);
               showButton("setup_chat",_SafeStr_2158.botSkills.indexOf(2) != -1);
               showButton("dance",_SafeStr_2158.botSkills.indexOf(4) != -1);
            }
            showButton("nux_take_tour",_SafeStr_2158.botSkills.indexOf(10) != -1);
         }
         showButton("wired_inspect",widget.handler.container.userDefinedRoomEvents.showInspectButton());
         for each(var _loc8_ in _SafeStr_2158.botSkillsWithCommands)
         {
            if(_loc8_.id == 7)
            {
               var _loc4_:_SafeCls_5986 = _loc3_.clone() as _SafeCls_5986;
               var _loc9_:Array = _loc8_.data.split(",");
               if(_loc9_.length == 2)
               {
                  null.findChildByName("label").caption = null[0];
                  null.name = ":link " + null[1];
                  null.visible = true;
                  _loc2_.addListItem(null);
               }
            }
            if(_loc8_.id == 8)
            {
               if(_loc8_.data == "")
               {
                  showButton("nux_proceed_1",true);
               }
               else
               {
                  _loc9_ = _loc8_.data.split(",");
                  if(_loc9_.length == 2)
                  {
                     var _loc10_:int = parseInt(null[1]);
                     if(_loc10_ == 1)
                     {
                        showButton("nux_proceed_1",true);
                        _SafeCls_5986(_loc2_.getListItemByName("nux_proceed_1")).findChildByName("label").caption = null[0];
                     }
                     else
                     {
                        _loc4_ = _loc1_.clone() as _SafeCls_5986;
                        _loc4_.visible = true;
                        null.name = "nux_proceed_" + 0;
                        null.findChildByName("label").caption = null[0];
                        _loc2_.addListItemAt(null,_loc2_.getListItemIndex(_loc2_.getListItemByName("nux_proceed_1")) + 0 - 1);
                     }
                  }
               }
            }
            if(_loc8_.id == 14)
            {
               _loc4_ = _loc3_.clone() as _SafeCls_5986;
               _loc9_ = _loc8_.data.split(",");
               if(_loc9_.length == 2)
               {
                  null.findChildByName("label").caption = null[0];
                  null.name = ":link navigator/search/" + null[1];
                  null.visible = true;
                  _loc2_.addListItem(null);
               }
            }
         }
         _loc2_.autoArrangeItems = true;
         _loc2_.visible = true;
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(_SafeStr_6927)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(!_window)
            {
               _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("avatar_menu_widget")).content as XML;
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
      
      override protected function buttonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:Point = null;
         var _loc5_:Rectangle = null;
         var _loc6_:RoomWidgetMessage = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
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
               _loc5_ = null;
               switch(param2.parent.name)
               {
                  case "pick":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_409(_SafeStr_2158.id));
                     break;
                  case "setup_chat":
                     _loc3_ = true;
                     _loc5_ = new Rectangle();
                     _window.getGlobalRectangle(_loc5_);
                     _loc4_ = new Point(_loc5_.x + _loc5_.width / 2,_loc5_.y + _loc5_.height);
                     widget.openBotSkillConfigurationView(_SafeStr_2158.id,2,_loc4_);
                     break;
                  case "random_walk":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,3,""));
                     break;
                  case "dress_up":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,1,""));
                     break;
                  case "dance":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,4,""));
                     break;
                  case "donate_to_all":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,25,""));
                     break;
                  case "donate_to_user":
                     _loc3_ = true;
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,24,""));
                     break;
                  case "nux_take_tour":
                     _loc3_ = true;
                     widget.component.context.createLinkEvent("help/tour");
                     widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,10,""));
                     break;
                  case "wired_inspect":
                     _loc3_ = true;
                     _loc6_ = new RoomWidgetUserActionMessage("RWUAM_WIRED_INSPECT_BOT",_SafeStr_2158.id);
                     widget.messageListener.processWidgetMessage(_loc6_);
                     break;
                  case "change_bot_name":
                     _loc3_ = true;
                     _loc5_ = new Rectangle();
                     _window.getGlobalRectangle(_loc5_);
                     _loc4_ = new Point(_loc5_.x + _loc5_.width / 2,_loc5_.y + _loc5_.height);
                     widget.openBotSkillConfigurationView(_SafeStr_2158.id,5,_loc4_);
               }
               if(param2.parent.name.indexOf(":link ") != -1)
               {
                  _loc8_ = param2.parent.name.substr(6,param2.parent.name.length - 6);
                  widget.component.context.createLinkEvent(_loc8_);
                  _loc3_ = true;
               }
               if(param2.parent.name.indexOf("nux_proceed_") != -1)
               {
                  _loc7_ = param2.parent.name.substr(12,param2.parent.name.length - 12);
                  widget.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2158.id,8,_loc7_));
                  _loc3_ = true;
               }
            }
            updateButtons();
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            _SafeStr_6541.removeView(this,false);
         }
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
 * @identifier _SafeCls_409 = "_-42R"
 * @identifier _SafeCls_1103 = "_-d12"
 * @identifier _SafeCls_2060 = "_-Dh"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6236 = "_-72z"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_564 = "_-Jc"
 * @identifier _SafePkg_1689 = "_-ge"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6705 = "_-u15"
 * @identifier _SafeStr_6927 = "_-v1S"
 */
