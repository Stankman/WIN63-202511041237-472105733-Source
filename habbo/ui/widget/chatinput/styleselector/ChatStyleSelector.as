package com.sulake.habbo.ui.widget.chatinput.styleselector
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.freeflowchat.style._SafeCls_6107;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputView;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class ChatStyleSelector implements _SafeCls_47
   {
      
      private static const GRID_SPACING:int = 1;
      
      private static const MAX_GRID_COLUMNS:int = 6;
      
      private static var _selected:ChatStyleGridEntry = null;
      
      private static var _styleRequiresUpdate:Boolean = false;
      
      private var _SafeStr_7590:RoomChatInputView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_6714:ChatStyleGridView;
      
      private var _SafeStr_2203:Vector.<ChatStyleGridEntry> = new Vector.<ChatStyleGridEntry>();
      
      private var _SafeStr_8516:_SafeCls_5959;
      
      private var _SafeStr_6982:Shape;
      
      public function ChatStyleSelector(param1:RoomChatInputView, param2:_SafeCls_5986, param3:ISessionDataManager)
      {
         super();
         _SafeStr_7590 = param1;
         _SafeStr_6714 = new ChatStyleGridView(this,_SafeStr_7590.sessionDataManager);
         _SafeStr_8516 = param1.widget.windowManager.buildFromXML(param1.widget.assets.getAssetByName("chatinput_chatstyle_template_xml").content as XML);
         _container = param2;
         _container.procedure = windowProc;
         _SafeStr_7590.chatStyleMenuContainer.addChild(_SafeStr_6714.window);
         _SafeStr_6714.window.x = 0;
         _SafeStr_6714.window.y = 0;
      }
      
      public function dispose() : void
      {
         while(_SafeStr_2203.length > 1)
         {
            _SafeStr_2203.pop();
         }
         _SafeStr_2203 = null;
         _SafeStr_6714.dispose();
         _SafeStr_6714 = null;
         if(_SafeStr_6982 && _SafeStr_6982.parent)
         {
            _SafeStr_6982.parent.removeChild(_SafeStr_6982);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6714 == null;
      }
      
      public function get chatInputView() : RoomChatInputView
      {
         return _SafeStr_7590;
      }
      
      public function addItem(param1:int, param2:BitmapData) : void
      {
         _SafeStr_2203.push(new ChatStyleGridEntry(param1,param2));
         var _loc3_:_SafeCls_5986 = getGridItemWindowWrapper(param2);
         _SafeStr_6714.grid.addGridItem(_loc3_);
         _loc3_.findChildByName("background_color").visible = false;
      }
      
      public function clear() : void
      {
         _SafeStr_2203.splice(0,_SafeStr_2203.length);
         _SafeStr_6714.grid.removeGridItems();
      }
      
      public function get selectedStyleId() : int
      {
         if(_styleRequiresUpdate && selected)
         {
            _styleRequiresUpdate = false;
            return selected.id;
         }
         return -1;
      }
      
      public function get selectedStyleBitmap() : BitmapData
      {
         if(selected)
         {
            return selected.bitmap;
         }
         return null;
      }
      
      public function initSelection() : void
      {
         selected = selected;
         _styleRequiresUpdate = false;
      }
      
      public function set gridColumns(param1:int) : void
      {
         param1 = Math.min(param1,6);
         var _loc2_:int = (param1 - 1) * (_SafeStr_8516.width + 1) + _SafeStr_8516.width;
         if(param1 > 1)
         {
            _SafeStr_6714.grid.width = _loc2_;
         }
         else
         {
            _SafeStr_6714.grid.width = _SafeStr_8516.width + 16;
         }
      }
      
      private function set selected(param1:ChatStyleGridEntry) : void
      {
         _selected = param1;
         _styleRequiresUpdate = true;
         var _loc4_:_SafeCls_6107 = _SafeStr_7590.widget.roomUi.chatStyleLibrary.getStyle(param1.id);
         if(_SafeStr_7590.window.findChildByName("chat_bg_preview") == null)
         {
            return;
         }
         var _loc2_:Sprite = _loc4_.getNewBackgroundSprite(16777215);
         var _loc3_:_SafeCls_6051 = _SafeCls_6051(_SafeStr_7590.window.findChildByName("chat_bg_preview"));
         _loc2_.width = _loc3_.width + _loc4_.overlap.width;
         _loc2_.height = _loc3_.height + _loc4_.overlap.y + _loc4_.overlap.height;
         _loc2_.y -= _loc4_.overlap.y;
         if(!_SafeStr_6982)
         {
            _SafeStr_6982 = new Shape();
         }
         else
         {
            _SafeStr_6982.graphics.clear();
         }
         _SafeStr_6982.graphics.beginFill(16711680);
         _SafeStr_6982.graphics.drawRect(0,0,_loc2_.width - 28,_loc2_.height);
         _loc3_.setDisplayObject(_loc2_);
         if(_loc2_.parent)
         {
            _loc2_.parent.addChild(_SafeStr_6982);
            _SafeStr_6982.x = _loc2_.x + 28;
            _SafeStr_6982.y = _loc2_.y;
            _loc2_.mask = _SafeStr_6982;
         }
         _SafeStr_7590.setInputFieldColor(_loc4_.textFormat.color as uint);
      }
      
      private function get selected() : ChatStyleGridEntry
      {
         if(_selected == null)
         {
            _selected = _SafeStr_2203[_SafeStr_2203.length - 1];
         }
         return _selected;
      }
      
      private function getGridItemWindowWrapper(param1:BitmapData) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_8516.clone());
         var _loc3_:_SafeCls_6139 = _SafeCls_6139(_loc2_.findChildByName("bubble_preview"));
         _loc3_.bitmap = param1;
         _loc3_.center();
         _loc2_.procedure = gridItemWindowProc;
         return _loc2_;
      }
      
      public function alignMenuToSelector() : void
      {
         if(_SafeStr_6714.window.visible)
         {
            _SafeStr_6714.alignToSelector(_container);
         }
      }
      
      private function windowProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6714.window.visible = !_SafeStr_6714.window.visible;
            alignMenuToSelector();
         }
      }
      
      private function gridItemWindowProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:int = _SafeStr_6714.grid.getGridItemIndex(param2);
            showBackgroundOnlyForItem(param2);
            selected = _SafeStr_2203[0];
            _SafeStr_6714.window.visible = false;
         }
         if(param1.type == "WME_OVER")
         {
            _SafeCls_5986(param2).findChildByName("background_color").color = 4291875024;
         }
         if(param1.type == "WME_OUT")
         {
            _SafeCls_5986(param2).findChildByName("background_color").color = 4294967295;
         }
      }
      
      private function showBackgroundOnlyForItem(param1:_SafeCls_5959) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6714.grid.numGridItems)
         {
            _SafeCls_5986(_SafeStr_6714.grid.getGridItemAt(_loc2_)).findChildByName("background_color").visible = false;
            _loc2_++;
         }
         _SafeCls_5986(param1).findChildByName("background_color").visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6107 = "_-E1H"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2203 = "_-Rm"
 * @identifier _SafeStr_6714 = "_-42u"
 * @identifier _SafeStr_6982 = "_-w1Q"
 * @identifier _SafeStr_7590 = "_-9q"
 * @identifier _SafeStr_8516 = "_-41h"
 */
