package com.sulake.habbo.catalog.collectibles
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.util._SafeCls_6171;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   
   public class CollectiblesRewardBoxView implements _SafeCls_47, _SafeCls_75
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2452:CollectiblesController;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_8210:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8775:Array = [];
      
      public function CollectiblesRewardBoxView(param1:CollectiblesController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("collectible_reward_xml").content),2) as _SafeCls_5986;
         _SafeStr_8210 = rotatingStar;
         _SafeStr_2452.registerUpdateReceiver(this,1);
         if(closeButton != null)
         {
            closeButton.addEventListener("WME_CLICK",onWindowCloseRequested);
         }
         if(okButton != null)
         {
            okButton.addEventListener("WME_CLICK",onWindowCloseRequested);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_2452.removeUpdateReceiver(this);
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      private function onWindowCloseRequested(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         showNextRewardOrClose();
      }
      
      private function hideWindow() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(2);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function showReward(param1:BaseItemWrapper, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_6080 = null;
         if(param1.baseItem == null)
         {
            return;
         }
         _SafeStr_8775.push(param1);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc3_ = _windowManager.getDesktop(2);
            if(_loc3_ != null)
            {
               _loc3_.addChild(_window);
            }
            showNextRewardOrClose();
         }
         else if(param2)
         {
            showNextRewardOrClose();
         }
      }
      
      private function showNextRewardOrClose() : void
      {
         var _loc1_:BaseItemWrapper = null;
         if(_SafeStr_8775.length > 0)
         {
            _loc1_ = _SafeStr_8775.shift();
            populateRewardItem(_loc1_);
         }
         else
         {
            hideWindow();
         }
      }
      
      private function populateRewardItem(param1:BaseItemWrapper) : void
      {
         productImage.productInfo = param1;
         setWindowColors(param1.baseItem.rarity);
         productNameText.caption = _SafeStr_2452.getProductName(param1);
         rarityText.text = param1.baseItem.rarity.toUpperCase();
      }
      
      private function setWindowColors(param1:String) : void
      {
         var _loc2_:uint = _SafeCls_6171.getRarityColor(param1);
         _window.color = _loc2_;
         background.color = _loc2_;
      }
      
      private function get background() : _SafeCls_5959
      {
         return _window.findChildByName("background") as _SafeCls_5959;
      }
      
      private function get productImage() : _SafeCls_6025
      {
         var _loc1_:_SafeCls_6062 = _window.findChildByName("product_image") as _SafeCls_6062;
         return _loc1_.widget as _SafeCls_6025;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _window.findChildByName("product_name") as ITextWindow;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close") as _SafeCls_5959;
      }
      
      private function get okButton() : _SafeCls_5973
      {
         return _window.findChildByName("ok_button") as _SafeCls_5973;
      }
      
      private function get rotatingStar() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("rotating_star") as IStaticBitmapWrapperWindow;
      }
      
      private function get rarityText() : ITextWindow
      {
         return _window.findChildByName("rarity_text") as ITextWindow;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = BG_STAR_ROTATE_SPEED * (param1 / 1000);
         _SafeStr_8210.rotation += _loc2_;
         _SafeStr_8210.rotation %= 360;
         _SafeStr_8210.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6171 = "_-S13"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_8210 = "_-l1o"
 * @identifier _SafeStr_8775 = "_-ay"
 */
