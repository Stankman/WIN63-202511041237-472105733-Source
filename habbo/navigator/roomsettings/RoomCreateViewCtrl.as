package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_174._SafeCls_2059;
   import _SafePkg_156._SafeCls_682;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.*;
   import com.sulake.habbo.navigator.domain.RoomLayout;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class RoomCreateViewCtrl
   {
      
      private static const ROOM_LIMIT_HC:int = 75;
      
      private static const ROOM_LIMIT_NON_SUBSCRIBER:int = 50;
      
      private var _navigator:_SafeCls_4297;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _layouts:Vector.<RoomLayout>;
      
      private var _selectedLayout:RoomLayout;
      
      private var _SafeStr_7472:Timer;
      
      private var _SafeStr_8824:Boolean = true;
      
      private var _SafeStr_8661:TextFieldManager;
      
      private var _SafeStr_8769:TextFieldManager;
      
      private var _SafeStr_7433:_SafeCls_6144;
      
      private var _maxVisitors:_SafeCls_6144;
      
      private var _SafeStr_8568:_SafeCls_6144;
      
      private var _SafeStr_8470:Array = [];
      
      public function RoomCreateViewCtrl(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
         _SafeStr_7472 = new Timer(100);
         _SafeStr_7472.addEventListener("timer",updateArrowPos);
         _layouts = new Vector.<RoomLayout>();
         _layouts.push(new RoomLayout(0,104,"a"));
         _layouts.push(new RoomLayout(0,94,"b"));
         _layouts.push(new RoomLayout(0,36,"c"));
         _layouts.push(new RoomLayout(0,84,"d"));
         _layouts.push(new RoomLayout(0,80,"e"));
         _layouts.push(new RoomLayout(0,80,"f"));
         _layouts.push(new RoomLayout(0,416,"i"));
         _layouts.push(new RoomLayout(0,320,"j"));
         _layouts.push(new RoomLayout(0,448,"k"));
         _layouts.push(new RoomLayout(0,352,"l"));
         _layouts.push(new RoomLayout(0,384,"m"));
         _layouts.push(new RoomLayout(0,372,"n"));
         _layouts.push(new RoomLayout(1,80,"g"));
         _layouts.push(new RoomLayout(1,74,"h"));
         _layouts.push(new RoomLayout(1,416,"o"));
         _layouts.push(new RoomLayout(1,352,"p"));
         _layouts.push(new RoomLayout(1,304,"q"));
         _layouts.push(new RoomLayout(1,336,"r"));
         _layouts.push(new RoomLayout(1,748,"u"));
         _layouts.push(new RoomLayout(1,438,"v"));
         _layouts.push(new RoomLayout(2,540,"t"));
         _layouts.push(new RoomLayout(2,512,"w"));
         _layouts.push(new RoomLayout(2,396,"x"));
         _layouts.push(new RoomLayout(2,440,"y"));
         _layouts.push(new RoomLayout(2,456,"z"));
         _layouts.push(new RoomLayout(2,208,"0"));
         _layouts.push(new RoomLayout(2,1009,"1"));
         _layouts.push(new RoomLayout(2,1044,"2"));
         _layouts.push(new RoomLayout(2,183,"3"));
         _layouts.push(new RoomLayout(2,254,"4"));
         _layouts.push(new RoomLayout(2,1024,"5"));
         _layouts.push(new RoomLayout(2,801,"6"));
         _layouts.push(new RoomLayout(2,354,"7"));
         _layouts.push(new RoomLayout(2,888,"8"));
         _layouts.push(new RoomLayout(2,926,"9"));
         _layouts.push(new RoomLayout(-1,2500,"snowwar1"));
         _layouts.push(new RoomLayout(-1,2500,"snowwar2"));
      }
      
      private static function addMouseClickListener(param1:_SafeCls_5959, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.setParamFlag(1,true);
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7472)
         {
            _SafeStr_7472.removeEventListener("timer",updateArrowPos);
            _SafeStr_7472.reset();
            _SafeStr_7472 = null;
         }
      }
      
      private function updateArrowPos(param1:Event) : void
      {
         var _loc3_:_SafeCls_6139 = _SafeCls_6139(_selectedLayout.view.findChildByName("select_arrow"));
         var _loc4_:int = Math.abs(_loc3_.y - 0) < 2 || Math.abs(_loc3_.y - 15) < 2 ? 1 : 2;
         _loc3_.y += _SafeStr_8824 ? _loc4_ : -_loc4_;
         if(_loc3_.y < 0)
         {
            _SafeStr_8824 = true;
            _loc3_.y = 0 + 1;
         }
         else if(_loc3_.y > 15)
         {
            _SafeStr_8824 = false;
            _loc3_.y = 15 - 1;
         }
      }
      
      public function hide() : void
      {
         if(_content)
         {
            _content.visible = false;
         }
      }
      
      public function show() : void
      {
         this.prepare();
         this._content.visible = true;
         this.refresh();
         this._content.activate();
         this._SafeStr_7472.start();
      }
      
      private function prepare() : void
      {
         if(this._content != null)
         {
            return;
         }
         _content = _SafeCls_5986(_navigator.getXmlWindow("roc_create_room"));
         _SafeStr_2134 = IItemListWindow(_content.findChildByName("layout_item_list"));
         refreshRoomThumbnails();
         var _loc4_:_SafeCls_5973 = getCreateButton();
         addMouseClickListener(_loc4_,onCreateButtonClick);
         var _loc1_:_SafeCls_5973 = getCancelButton();
         addMouseClickListener(_loc1_,onCancelButtonClick);
         var _loc3_:_SafeCls_5959 = _content.findChildByTag("close");
         addMouseClickListener(_loc3_,onCancelButtonClick);
         _SafeStr_8661 = new TextFieldManager(_navigator,ITextFieldWindow(_content.findChildByName("room_name_input")),25,null,_navigator.getText("navigator.createroom.roomnameinfo"));
         _SafeStr_8769 = new TextFieldManager(_navigator,ITextFieldWindow(_content.findChildByName("room_desc_input")),128,null,_navigator.getText("navigator.createroom.roomdescinfo"));
         prepareCategorySelection();
         prepareTradeModeSelection();
         refreshMaxVisitors(50);
         var _loc2_:Rectangle = Util.getLocationRelativeTo(_content.desktop,_content.width,_content.height);
         _content.x = _loc2_.x;
         _content.y = _loc2_.y;
      }
      
      private function prepareCategorySelection() : void
      {
         _SafeStr_7433 = _content.findChildByName("categories_list") as _SafeCls_6144;
         var _loc1_:Array = [];
         _SafeStr_8470 = [];
         for each(var _loc2_ in _navigator.data.visibleCategories)
         {
            if(!_loc2_.automatic && (!_loc2_.staffOnly || _loc2_.staffOnly && _navigator.sessionData.hasSecurity(7)))
            {
               _SafeStr_8470.push(_loc2_);
               _loc1_.push(_loc2_.visibleName);
            }
         }
         _SafeStr_7433.populate(_loc1_);
         _SafeStr_7433.selection = 0;
      }
      
      private function prepareTradeModeSelection() : void
      {
         _SafeStr_8568 = _content.findChildByName("trade_settings_list") as _SafeCls_6144;
         var _loc1_:Array = [];
         _loc1_.push("${navigator.roomsettings.trade_not_allowed}");
         _loc1_.push("${navigator.roomsettings.trade_not_with_Controller}");
         _loc1_.push("${navigator.roomsettings.trade_allowed}");
         _SafeStr_8568.populate(_loc1_);
         _SafeStr_8568.selection = 0;
      }
      
      public function refresh() : void
      {
         _SafeStr_8661.goBackToInitialState();
         _SafeStr_8661.input.textBackgroundColor = 4294967295;
         _SafeStr_8769.goBackToInitialState();
         _SafeStr_8769.input.textBackgroundColor = 4294967295;
         _SafeStr_8568.selection = 0;
         _SafeStr_7433.selection = 0;
         _selectedLayout = _layouts[0];
         this.refreshRoomThumbnails();
         if(_navigator.sessionData.hasVip)
         {
            refreshMaxVisitors(75);
         }
         else
         {
            refreshMaxVisitors(50);
         }
         refreshSelection();
      }
      
      private function refreshMaxVisitors(param1:int) : void
      {
         _maxVisitors = _content.findChildByName("visitors_list") as _SafeCls_6144;
         var _loc3_:Array = [];
         var _loc2_:int = 10;
         while(0 <= param1)
         {
            _loc3_.push("" + 0);
            _loc2_ = 0 + 5;
         }
         _maxVisitors.populate(_loc3_);
         _maxVisitors.selection = 0;
      }
      
      private function refreshSelection() : void
      {
         var _loc2_:* = false;
         var _loc3_:ITextWindow = null;
         for each(var _loc1_ in _layouts)
         {
            if(_loc1_.view != null)
            {
               _loc2_ = _loc1_ == _selectedLayout;
               _loc1_.view.findChildByName("bg_sel").visible = _loc2_;
               _loc1_.view.findChildByName("bg_unsel").visible = !_loc2_;
               _loc3_ = ITextWindow(_loc1_.view.findChildByName("tile_size_txt"));
               _loc3_.textColor = _loc2_ ? 4294967295 : 4278190080;
               _loc3_.color = _loc2_ ? 4285432196 : 4291546059;
               _navigator.refreshButton(_loc1_.view,"tile_icon_black",!_loc2_,null,0);
               _navigator.refreshButton(_loc1_.view,"tile_icon_white",_loc2_,null,0);
               _navigator.refreshButton(_loc1_.view,"select_arrow",_loc2_,null,0);
            }
         }
      }
      
      private function refreshRoomThumbnails() : void
      {
         var _loc9_:_SafeCls_5959 = null;
         var _loc6_:_SafeCls_5986 = null;
         var _loc5_:int = 0;
         var _loc1_:RoomLayout = null;
         var _loc2_:_SafeCls_5986 = null;
         var _loc4_:_SafeCls_5959 = null;
         while(_SafeStr_2134.numListItems > 0)
         {
            _loc9_ = _SafeStr_2134.removeListItemAt(0);
            _loc9_.destroy();
         }
         for each(var _loc7_ in _layouts)
         {
            if(_loc7_.view != null)
            {
               _loc7_.view.destroy();
               _loc7_.view = null;
            }
         }
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _layouts.length)
         {
            _loc1_ = _layouts[_loc5_];
            if(isAllowed(_loc1_,false))
            {
               if(_loc3_ == 0)
               {
                  _loc6_ = getRow();
                  _SafeStr_2134.addListItem(_loc6_);
               }
               addThumbnail(_loc6_,_layouts[_loc5_],_loc3_ % 2 == 0);
               _loc3_ = _loc3_ == 0 ? 1 : 0;
            }
            _loc5_++;
         }
         refreshSelection();
         var _loc8_:String = null;
         if(_navigator.sessionData.clubLevel < 2 && !_navigator.getBoolean("habbo_club_buy_disabled"))
         {
            _loc8_ = "roc_vip_promo";
         }
         if(_loc8_ != null)
         {
            _loc2_ = _SafeCls_5986(_navigator.getXmlWindow(_loc8_));
            if(_loc2_)
            {
               _loc4_ = _loc2_.findChildByName("link");
               addMouseClickListener(_loc4_,onHcMoreClick);
               _SafeStr_2134.addListItem(_loc2_);
            }
         }
      }
      
      private function addThumbnail(param1:_SafeCls_5986, param2:RoomLayout, param3:Boolean) : void
      {
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(_navigator.getXmlWindow("roc_room_thumbnail"));
         _loc5_.tags.push(param2.name);
         if(!param3)
         {
            _loc5_.x = _loc5_.width;
         }
         addMouseClickListener(_loc5_,onContPicClick);
         var _loc4_:IStaticBitmapWrapperWindow = _loc5_.findChildByName("bg_pic") as IStaticBitmapWrapperWindow;
         _loc4_.assetUri = "${image.library.url}newroom/model_" + param2.name + ".png";
         param1.addChild(_loc5_);
         _navigator.sessionData.clubLevel >= 2;
         param1.width = 2 * _loc5_.width;
         param1.height = _loc5_.height;
         param2.view = _loc5_;
         ITextWindow(param2.view.findChildByName("tile_size_txt")).text = param2.tileSize + " " + _navigator.getText("navigator.createroom.tilesize");
         _loc5_.findChildByName("club_icon").visible = param2.requiredClubLevel == 1 || param2.requiredClubLevel == 2;
      }
      
      private function isAllowed(param1:RoomLayout, param2:Boolean = true) : Boolean
      {
         switch(param1.requiredClubLevel)
         {
            case 0:
               return true;
            case 1:
               return !param2 || _navigator.sessionData.hasClub;
            case 2:
               return !param2 || _navigator.sessionData.hasVip;
            default:
               return _navigator.sessionData.hasSecurity(4);
         }
      }
      
      private function getRow() : _SafeCls_5986
      {
         return _SafeCls_5986(_navigator.windowManager.createWindow("","",4,0,16,new Rectangle(0,0,100,300)));
      }
      
      private function isMandatoryFieldsFilled() : Boolean
      {
         return _SafeStr_8661.checkMandatory(_navigator.getText("navigator.createroom.nameerr"));
      }
      
      private function getCreateButton() : _SafeCls_5973
      {
         return _SafeCls_5973(_content.findChildByName("create_button"));
      }
      
      private function getCancelButton() : _SafeCls_5973
      {
         return _SafeCls_5973(_content.findChildByName("back_button"));
      }
      
      private function onChooseLayout(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:RoomLayout = getLayout(param2);
         if(isAllowed(_loc3_,true))
         {
            _selectedLayout = _loc3_;
            refreshSelection();
         }
         else
         {
            _navigator.openCatalogClubPage("RoomCreateViewCtrl");
         }
      }
      
      private function getLayout(param1:_SafeCls_5959) : RoomLayout
      {
         return findLayout(param1.tags[0]);
      }
      
      private function findLayout(param1:String) : RoomLayout
      {
         for each(var _loc2_ in _layouts)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return _layouts[0];
      }
      
      private function onContPicClick(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5986 = param1.target as _SafeCls_5986;
         onChooseLayout(param1,_loc2_);
      }
      
      private function onCancelButtonClick(param1:_SafeCls_5966) : void
      {
         close();
      }
      
      private function onHcMoreClick(param1:_SafeCls_5966) : void
      {
         _SafeCls_48.log("HC LINK CLICKED");
         _navigator.openCatalogClubPage("RoomCreateViewCtrl");
      }
      
      private function onCreateButtonClick(param1:_SafeCls_5966) : void
      {
         var _loc8_:String = _SafeStr_8661.getText();
         var _loc3_:String = _SafeStr_8769.getText();
         var _loc5_:String = "model_" + _selectedLayout.name;
         var _loc2_:int = parseInt(_maxVisitors.enumerateSelection()[_maxVisitors.selection]);
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         for each(var _loc7_ in _SafeStr_8470)
         {
            if(_SafeStr_7433.selection == _loc4_)
            {
               _loc9_ = _loc7_.nodeId;
               break;
            }
            _loc4_++;
         }
         var _loc6_:int = _SafeStr_8568.selection;
         if(!isMandatoryFieldsFilled())
         {
            return;
         }
         _navigator.send(new _SafeCls_682(_loc8_,_loc3_,_loc5_,_loc9_,_loc2_,_loc6_));
      }
      
      private function close() : void
      {
         this._content.visible = false;
         this._SafeStr_7472.reset();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_682 = "_-TW"
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7433 = "_-327"
 * @identifier _SafeStr_7472 = "_-fQ"
 * @identifier _SafeStr_8470 = "_-30"
 * @identifier _SafeStr_8568 = "_-1N"
 * @identifier _SafeStr_8661 = "_-1y"
 * @identifier _SafeStr_8769 = "_-7k"
 * @identifier _SafeStr_8824 = "_-F1q"
 */
