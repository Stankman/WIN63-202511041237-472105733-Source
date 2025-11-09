package com.sulake.habbo.catalog.special_items_display
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.special_items_display.model._SafeCls_6163;
   import com.sulake.habbo.catalog.special_items_display.view.SpecialItemElementView;
   import com.sulake.habbo.catalog.special_items_display.view.SpecialItemPageButtonView;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6153;
   
   public class SpecialItemsView implements _SafeCls_75, _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const BLEND_BUFFERING:Number = 0.1;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2452:SpecialItemsController;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8415:IRegionWindow;
      
      private var _SafeStr_8567:_SafeCls_6062;
      
      private var _SafeStr_7249:Vector.<SpecialItemPageButtonView> = new Vector.<SpecialItemPageButtonView>();
      
      private var _SafeStr_6769:SpecialItemPageButtonView;
      
      private var _SafeStr_7452:Vector.<SpecialItemElementView> = new Vector.<SpecialItemElementView>();
      
      private var _latestDisplayKey:String = "";
      
      private var _SafeStr_6752:int;
      
      private var _SafeStr_7087:Boolean;
      
      private var _SafeStr_6672:Number;
      
      private var _SafeStr_7213:Number;
      
      private var _SafeStr_6840:Boolean;
      
      private var _SafeStr_6621:int = 0;
      
      private var _SafeStr_7030:int;
      
      private var _SafeStr_9078:Number = 1;
      
      private var _SafeStr_10000:Number = 1;
      
      public function SpecialItemsView(param1:SpecialItemsController, param2:_SafeCls_4295)
      {
         super();
         _windowManager = param2;
         _SafeStr_2452 = param1;
         _window = _windowManager.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("special_items_display_xml").content),1) as _SafeCls_6138;
         _SafeStr_8415 = pageList.getListItemAt(0) as IRegionWindow;
         pageList.removeListItems();
         _SafeStr_8567 = itemRotation.removeChildAt(0) as _SafeCls_6062;
         closeButton.addEventListener("WME_CLICK",onClose);
         previousButton.addEventListener("WME_CLICK",onPreviousClick);
         nextButton.addEventListener("WME_CLICK",onNextClick);
         _SafeStr_2452.registerUpdateReceiver(this,1);
         hide();
      }
      
      private function get localizations() : _SafeCls_52
      {
         return _SafeStr_2452.localizationManager;
      }
      
      public function displayNewData() : void
      {
         if(_SafeStr_2452.key != _latestDisplayKey)
         {
            _window.caption = localizations.getLocalizationWithParams("special_items.title","","set_name",localizations.getLocalization("special_items." + _SafeStr_2452.key + ".title"));
            setTitleText.text = localizations.getLocalization("special_items." + _SafeStr_2452.key + ".header.title");
            setDescText.text = localizations.getLocalization("special_items." + _SafeStr_2452.key + ".header.desc");
            initializePages();
            initializeElements();
            resetToFirstElement();
         }
         _latestDisplayKey = _SafeStr_2452.key;
         _window.activate();
      }
      
      private function clearPages() : void
      {
         pageList.removeListItems();
         for each(var _loc1_ in _SafeStr_7249)
         {
            _loc1_.dispose();
         }
         _SafeStr_6769 = null;
         _SafeStr_7249 = new Vector.<SpecialItemPageButtonView>();
      }
      
      private function initializePages() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SpecialItemPageButtonView = null;
         clearPages();
         _loc2_ = 0;
         while(_loc2_ < totalElements)
         {
            _loc1_ = new SpecialItemPageButtonView(this,_loc2_);
            pageList.addListItem(_loc1_.window);
            _SafeStr_7249.push(_loc1_);
            _loc2_ += 1;
         }
         if(_SafeStr_2452.items.length == 0)
         {
            return;
         }
         _SafeStr_6769 = _SafeStr_7249[0];
         _SafeStr_6769.selected = true;
      }
      
      private function clearElements() : void
      {
         for each(var _loc1_ in _SafeStr_7452)
         {
            itemRotation.removeChild(_loc1_.window);
            _loc1_.dispose();
         }
         _SafeStr_7452 = new Vector.<SpecialItemElementView>();
      }
      
      private function initializeElements() : void
      {
         var _loc2_:SpecialItemElementView = null;
         clearElements();
         for each(var _loc1_ in _SafeStr_2452.items)
         {
            _loc2_ = new SpecialItemElementView(this,_loc1_);
            itemRotation.addChild(_loc2_.window);
            _SafeStr_7452.push(_loc2_);
         }
      }
      
      public function resetToFirstElement() : void
      {
         if(_SafeStr_2452.items.length == 0)
         {
            return;
         }
         selectedPage = 0;
         var _loc1_:_SafeCls_6163 = _SafeStr_2452.items[0];
         _SafeStr_7030 = -1;
         setItemPlaque(_loc1_);
         _SafeStr_6752 = 0;
         _SafeStr_7087 = false;
         _SafeStr_6672 = 0;
         _SafeStr_7213 = 0;
         _SafeStr_6840 = false;
         _SafeStr_6621 = 0;
         updateRotationAnimation();
         plaqueAndSpotlightBlend = 1;
      }
      
      public function updateRotationAnimation() : void
      {
         for each(var _loc1_ in _SafeStr_7452)
         {
            _loc1_.updateRotation(_SafeStr_6672);
         }
      }
      
      public function setItemPlaque(param1:_SafeCls_6163) : void
      {
         if(param1.index == _SafeStr_7030)
         {
            return;
         }
         _SafeStr_7030 = param1.index;
         itemTitleText.text = param1.name;
         itemDescText.text = param1.description;
         (productIconWidget.widget as _SafeCls_6153).productInfo = param1;
      }
      
      public function get totalElements() : int
      {
         return _SafeStr_2452.items.length;
      }
      
      private function onNextClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_7087 && !_SafeStr_6840;
         navigateTo((_SafeStr_6752 + 1) % totalElements,true,false);
         _SafeStr_6621 = Math.max(0,_SafeStr_6621);
         if(_loc2_ && (_SafeStr_6672 > _SafeStr_6752 - 1 && _SafeStr_6672 < _SafeStr_6752 || _SafeStr_6672 > totalElements - 1 && _SafeStr_6752 == 0))
         {
            _SafeStr_6621 += 1;
         }
      }
      
      private function onPreviousClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_7087 && _SafeStr_6840;
         navigateTo((_SafeStr_6752 - 1 + totalElements) % totalElements,true,true);
         _SafeStr_6621 = Math.min(0,_SafeStr_6621);
         if(_loc2_ && (_SafeStr_6672 > _SafeStr_6752 && _SafeStr_6672 < _SafeStr_6752 + 1))
         {
            _SafeStr_6621 -= 1;
         }
      }
      
      public function navigateTo(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         _SafeStr_6752 = param1;
         selectedPage = param1;
         if(!param2)
         {
            _SafeStr_6621 = 0;
            param3 = false;
            if(_SafeStr_6672 > param1)
            {
               param3 = true;
            }
         }
         _SafeStr_6840 = param3;
         if(!_SafeStr_7087)
         {
            _SafeStr_7213 = 0;
            _SafeStr_7087 = true;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc4_:Number = NaN;
         if(!_SafeStr_7087)
         {
            return;
         }
         var _loc2_:int = totalElements;
         var _loc5_:Number = 1000 / param1;
         var _loc7_:Number = _SafeStr_6752 - _SafeStr_6672;
         if(_loc7_ > 0 && _SafeStr_6840)
         {
            _loc7_ -= _loc2_;
         }
         else if(_loc7_ < 0 && !_SafeStr_6840)
         {
            _loc7_ += _loc2_;
         }
         if(!_SafeStr_6840 && _SafeStr_6621 > 0 || _SafeStr_6840 && _SafeStr_6621 < 0)
         {
            _loc7_ += _SafeStr_6621 * _loc2_;
         }
         var _loc3_:Number = Math.abs(_loc7_) * 2;
         var _loc6_:* = _loc3_ > _SafeStr_7213;
         if(_loc6_)
         {
            _loc3_ = _SafeStr_7213 * 0.95 + _loc3_ * 0.05;
         }
         else
         {
            _loc3_ = _SafeStr_7213 * 0.85 + _loc3_ * 0.15;
         }
         _loc3_ = Math.max(0.05,_loc3_);
         var _loc8_:Number = _loc3_ / _loc5_;
         if(_SafeStr_6840)
         {
            _loc8_ *= -1;
         }
         _SafeStr_7213 = _loc3_;
         if(!_SafeStr_6840 && _loc8_ > _loc7_ || _SafeStr_6840 && _loc8_ < _loc7_)
         {
            _SafeStr_7087 = false;
            _SafeStr_6672 = _SafeStr_6752;
            _SafeStr_6621 = 0;
         }
         else
         {
            _SafeStr_6672 += _loc8_;
            if(_SafeStr_6621 != 0)
            {
               _loc4_ = _loc7_ % _loc2_;
               if(_SafeStr_6621 > 0 && !_SafeStr_6840 && _loc8_ > _loc4_)
               {
                  _SafeStr_6621 -= 1;
               }
               else if(_SafeStr_6621 < 0 && _SafeStr_6840 && _loc8_ < _loc4_)
               {
                  _SafeStr_6621 += 1;
               }
            }
            if(_SafeStr_6672 > _loc2_)
            {
               _SafeStr_6672 -= _loc2_;
            }
            else if(_SafeStr_6672 < 0)
            {
               _SafeStr_6672 += _loc2_;
            }
         }
         updatePlaqueAndSpotlight();
         updateRotationAnimation();
      }
      
      private function updatePlaqueAndSpotlight() : void
      {
         var _loc3_:SpecialItemElementView = null;
         var _loc2_:Number = NaN;
         if(!_SafeStr_7087)
         {
            plaqueAndSpotlightBlend = 1;
            setItemPlaque(_SafeStr_7452[_SafeStr_6752].item);
            return;
         }
         var _loc1_:* = 0;
         if(_SafeStr_7030 != -1)
         {
            _loc3_ = _SafeStr_7452[_SafeStr_7030];
            _loc1_ = _loc3_.focusValue;
         }
         if(_SafeStr_7030 != _SafeStr_6752 && _SafeStr_7030 != -1 && _loc1_ == 0)
         {
            _SafeStr_7030 = -1;
         }
         if(_SafeStr_7030 != _SafeStr_6752 && _SafeStr_6621 == 0 && _SafeStr_7213 < Math.min(2,totalElements - 1))
         {
            _loc3_ = _SafeStr_7452[_SafeStr_6752];
            _loc2_ = _loc3_.focusValue;
            if(_loc2_ > _loc1_)
            {
               _loc1_ = _loc2_;
               setItemPlaque(_loc3_.item);
            }
         }
         plaqueAndSpotlightBlend = _loc1_;
      }
      
      public function set plaqueAndSpotlightBlend(param1:Number) : void
      {
         if(param1 > 0.8)
         {
            var _loc6_:Number = 0.4 + (param1 - 0.8) / 0.2 * 0.6;
         }
         var _loc4_:Boolean = Math.abs(_SafeStr_9078 - param1) > 0.1 || param1 == 0 && _SafeStr_9078 != 0 || param1 == 1 && _SafeStr_9078 != 1;
         if(_loc4_)
         {
            _SafeStr_9078 = param1;
            itemTitleText.blend = param1;
            itemDescText.blend = param1;
            (productIconWidget.widget as _SafeCls_6153).blend = param1;
            var _loc3_:IScrollbarWindow = itemScrollArea.findChildByName("_SCROLLBAR") as IScrollbarWindow;
            var _loc7_:_SafeCls_5959 = null.findChildByName("slider_track");
            var _loc5_:_SafeCls_5959 = _loc7_.findChildByName("slider_bar");
            null.blend = param1;
            null.blend = param1;
         }
      }
      
      public function set selectedPage(param1:int) : void
      {
         if(_SafeStr_6769 != null)
         {
            _SafeStr_6769.selected = false;
            _SafeStr_6769 = null;
         }
         if(param1 >= 0 && param1 < _SafeStr_7249.length)
         {
            _SafeStr_6769 = _SafeStr_7249[param1];
            _SafeStr_6769.selected = true;
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(!isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
               _window.center();
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clearPages();
         _SafeStr_2452.removeUpdateReceiver(this);
         _SafeStr_6752 = 0;
         _SafeStr_7087 = false;
         _SafeStr_6672 = 0;
         _SafeStr_7213 = 0;
         _SafeStr_6840 = false;
         _SafeStr_7030 = 0;
         _window.dispose();
         _window = null;
         _SafeStr_8415.dispose();
         _SafeStr_8415 = null;
         _SafeStr_8567.dispose();
         _SafeStr_8567 = null;
         _SafeStr_2452 = null;
         _windowManager = null;
         _SafeStr_7249 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get pageTemplate() : IRegionWindow
      {
         return _SafeStr_8415;
      }
      
      public function get productDisplayTemplate() : _SafeCls_6062
      {
         return _SafeStr_8567;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get setTitleText() : ITextWindow
      {
         return _window.findChildByName("set_title") as ITextWindow;
      }
      
      private function get setDescText() : ITextWindow
      {
         return _window.findChildByName("set_desc") as ITextWindow;
      }
      
      private function get platformImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("platform_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get spotlightImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("spotlight_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get itemRotation() : _SafeCls_5986
      {
         return _window.findChildByName("item_rotation") as _SafeCls_5986;
      }
      
      private function get spotlightBaseImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("spotlight_base_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get previousButton() : IRegionWindow
      {
         return _window.findChildByName("previous_button") as IRegionWindow;
      }
      
      private function get nextButton() : IRegionWindow
      {
         return _window.findChildByName("next_button") as IRegionWindow;
      }
      
      private function get pageList() : IItemListWindow
      {
         return _window.findChildByName("page_list") as IItemListWindow;
      }
      
      private function get itemTitleText() : ITextWindow
      {
         return _window.findChildByName("item_title") as ITextWindow;
      }
      
      private function get itemDescText() : ITextWindow
      {
         return _window.findChildByName("item_desc") as ITextWindow;
      }
      
      private function get productIconWidget() : _SafeCls_6062
      {
         return _window.findChildByName("product_icon") as _SafeCls_6062;
      }
      
      private function get itemScrollArea() : IScrollableListWindow
      {
         return _window.findChildByName("item_scroll_area") as IScrollableListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6153 = "_-nY"
 * @identifier _SafeCls_6163 = "_-E1G"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6621 = "_-D25"
 * @identifier _SafeStr_6672 = "_-g17"
 * @identifier _SafeStr_6752 = "_-vw"
 * @identifier _SafeStr_6769 = "_-A2E"
 * @identifier _SafeStr_6840 = "_-H12"
 * @identifier _SafeStr_7030 = "_-21X"
 * @identifier _SafeStr_7087 = "_-A26"
 * @identifier _SafeStr_7213 = "_-gO"
 * @identifier _SafeStr_7249 = "_-61L"
 * @identifier _SafeStr_7452 = "_-F1x"
 * @identifier _SafeStr_8415 = "_-OI"
 * @identifier _SafeStr_8567 = "_-N2c"
 * @identifier _SafeStr_9078 = "_-J1K"
 * @identifier _SafeStr_10000 = "_-42d"
 */
