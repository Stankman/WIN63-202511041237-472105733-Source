package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.common._SafeCls_6272;
   import com.sulake.habbo.avatar.view.AvatarEditorNameChangeView;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AvatarEditorView
   {
      
      public static var THUMB_WINDOW:_SafeCls_5986;
      
      public static var COLOUR_WINDOW:_SafeCls_5986;
      
      public static var TAB_BACKGROUND_COLOUR:int = 6710886;
      
      private static const SAVE_TIMEOUT_MS:int = 1500;
      
      private static const DEFAULT_LOCATION:Point = new Point(100,30);
      
      private var _SafeStr_6566:HabboAvatarEditor;
      
      private var _SafeStr_6569:_SafeCls_5986;
      
      private var _SafeStr_9087:String;
      
      private var _SafeStr_6896:ITabContextWindow;
      
      private var _SafeStr_6630:_SafeCls_6138;
      
      private var _SafeStr_7391:_SafeCls_5986;
      
      private var _SafeStr_7203:Timer;
      
      private var _SafeStr_8229:int = 4;
      
      private var _SafeStr_8852:String;
      
      private var _showWardrobeOnUpdate:Boolean = true;
      
      private var _SafeStr_8573:Array = [];
      
      private var _SafeStr_7773:Array = ["generic","head","torso","legs","hotlooks","wardrobe","nfts"];
      
      private var _categoryContainers:Dictionary;
      
      private var _SafeStr_6714:_SafeCls_6272;
      
      private var _SafeStr_9976:_SafeCls_6272;
      
      private var _SafeStr_8999:AvatarEditorNameChangeView;
      
      public function AvatarEditorView(param1:HabboAvatarEditor, param2:Array)
      {
         super();
         _SafeStr_6566 = param1;
         _SafeStr_7203 = new Timer(1500,1);
         _SafeStr_7203.addEventListener("timer",onUpdate);
         if(param1.manager.getBoolean("effects.in.avatar.editor"))
         {
            _SafeStr_7773.push("effects");
         }
         if(param2 == null)
         {
            param2 = _SafeStr_7773;
         }
         for each(var _loc3_ in param2)
         {
            _SafeStr_8573.push(_loc3_);
         }
         createWindow();
      }
      
      public function dispose() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_5986 = null;
         var _loc1_:_SafeCls_5986 = null;
         if(_SafeStr_7203 != null)
         {
            _SafeStr_7203.stop();
            _SafeStr_7203.removeEventListener("timer",onUpdate);
            _SafeStr_7203 = null;
         }
         if(_SafeStr_6896)
         {
            _SafeStr_6896.dispose();
            _SafeStr_6896 = null;
         }
         if(_SafeStr_6569)
         {
            _SafeStr_6569.dispose();
            _SafeStr_6569 = null;
         }
         if(_SafeStr_7391 != null)
         {
            _SafeStr_7391.dispose();
            _SafeStr_7391 = null;
         }
         if(_SafeStr_6630)
         {
            _SafeStr_6630.dispose();
            _SafeStr_6630 = null;
         }
         if(_SafeStr_6569 != null)
         {
            _loc3_ = _SafeStr_6569.findChildByName("figureContainer") as _SafeCls_5986;
            if(_loc3_ != null)
            {
               while(_loc3_.numChildren > 0)
               {
                  _loc3_.removeChildAt(0);
               }
            }
            _loc2_ = _SafeStr_6569.findChildByName("contentArea") as _SafeCls_5986;
            if(_loc2_ != null)
            {
               while(_loc2_.numChildren > 0)
               {
                  _loc2_.removeChildAt(0);
               }
            }
            _loc1_ = _SafeStr_6569.findChildByName("sideContainer") as _SafeCls_5986;
            if(_loc1_ != null)
            {
               while(_loc1_.numChildren > 0)
               {
                  _loc1_.removeChildAt(0);
               }
            }
            _SafeStr_6566 = null;
         }
      }
      
      public function getFrame(param1:Array, param2:String = null) : _SafeCls_6138
      {
         if(_SafeStr_6630)
         {
            _SafeStr_6630.visible = true;
            _SafeStr_6630.activate();
            return _SafeStr_6630;
         }
         if(_SafeStr_6630)
         {
            _SafeStr_6630.dispose();
            _SafeStr_6630 = null;
         }
         var _loc3_:XmlAsset = _SafeStr_6566.manager.assets.getAssetByName("AvatarEditorFrame") as XmlAsset;
         if(_loc3_)
         {
            _SafeStr_6630 = _SafeStr_6566.manager.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_6138;
         }
         if(_SafeStr_6630 == null)
         {
            return null;
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6630.findChildByName("maincontent") as _SafeCls_5986;
         if(!embedToContext(_loc4_,param1))
         {
            _SafeStr_6630.dispose();
            _SafeStr_6630 = null;
            return null;
         }
         if(param2 && _SafeStr_6630.header != null)
         {
            _SafeStr_6630.header.title.text = param2;
         }
         _SafeStr_6630.position = DEFAULT_LOCATION;
         _SafeStr_6630.findChildByName("header_button_close").procedure = windowEventProc;
         return _SafeStr_6630;
      }
      
      public function embedToContext(param1:_SafeCls_5986, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         if(!validateAvailableCategories(param2))
         {
            return false;
         }
         if(param1)
         {
            _loc3_ = int(param1.getChildIndex(_SafeStr_6569));
            if(_loc3_)
            {
               param1.removeChildAt(_loc3_);
            }
            param1.addChild(_SafeStr_6569);
         }
         else
         {
            if(_SafeStr_7391 == null)
            {
               _SafeStr_7391 = _SafeStr_6566.manager.windowManager.createWindow("avatarEditorContainer","",4,3,0x020000 | 1,new Rectangle(0,0,2,2),null,0) as _SafeCls_5986;
               _SafeStr_7391.addChild(_SafeStr_6569);
            }
            _loc3_ = int(_SafeStr_7391.getChildIndex(_SafeStr_6569));
            if(_loc3_)
            {
               param1.removeChildAt(_loc3_);
            }
            _SafeStr_7391.visible = true;
         }
         return true;
      }
      
      public function validateAvailableCategories(param1:Array) : Boolean
      {
         if(param1 == null)
         {
            return validateAvailableCategories(_SafeStr_7773);
         }
         if(param1.length != _SafeStr_8573.length)
         {
            return false;
         }
         for each(var _loc2_ in param1)
         {
            if(_SafeStr_8573.indexOf(_loc2_) < 0)
            {
               return false;
            }
         }
         return true;
      }
      
      private function onUpdate(param1:Event = null) : void
      {
         _SafeStr_7203.stop();
         if(_SafeStr_6569)
         {
            _SafeStr_6569.findChildByName("save").enable();
         }
      }
      
      public function show() : void
      {
         if(_SafeStr_6630)
         {
            _SafeStr_6630.visible = true;
         }
         else if(_SafeStr_6569)
         {
            _SafeStr_6569.visible = true;
         }
      }
      
      public function hide() : void
      {
         if(_SafeStr_6630)
         {
            _SafeStr_6630.visible = false;
         }
         else if(_SafeStr_6569)
         {
            _SafeStr_6569.visible = false;
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6569 == null)
         {
            _SafeStr_6569 = _SafeStr_6566.manager.windowManager.buildFromXML((_SafeStr_6566.manager.assets.getAssetByName("AvatarEditorContent") as XmlAsset).content as XML) as _SafeCls_5986;
         }
         if(THUMB_WINDOW == null)
         {
            THUMB_WINDOW = _SafeStr_6569.findChildByName("thumb_template") as _SafeCls_5986;
            if(THUMB_WINDOW)
            {
               _SafeStr_6569.removeChild(THUMB_WINDOW);
            }
         }
         if(COLOUR_WINDOW == null)
         {
            COLOUR_WINDOW = _SafeStr_6569.findChildByName("palette_template") as _SafeCls_5986;
            if(COLOUR_WINDOW)
            {
               _SafeStr_6569.removeChild(COLOUR_WINDOW);
            }
         }
         if(_SafeStr_6566.manager != null && _SafeStr_6566.manager.sessionData != null)
         {
            _SafeStr_6569.findChildByName("avatar_name").caption = _SafeStr_6566.manager.sessionData.userName;
            if(_SafeStr_6566.manager.getBoolean("premium.name.change.enabled"))
            {
               _SafeStr_6569.findChildByName("avatar_name_change").visible = true;
            }
         }
         _SafeStr_6569.procedure = windowEventProc;
         _SafeStr_6896 = _SafeStr_6569.findChildByName("mainTabs") as ITabContextWindow;
         var _loc1_:Vector.<String> = new Vector.<String>(0);
         var _loc4_:int = _SafeStr_6896.numTabItems - 1;
         while(true)
         {
            var _loc3_:ITabButtonWindow = _SafeStr_6896.getTabItemAt(0);
            _loc1_.push(null.name);
            _loc4_--;
         }
      }
      
      public function update() : void
      {
         var _loc1_:_SafeCls_5959 = _SafeStr_6569.findChildByName("wardrobeButtonContainer") as _SafeCls_5959;
         if(_loc1_ && _SafeStr_6566.manager.sessionData)
         {
            _loc1_.visible = _SafeStr_6566.manager.sessionData.hasClub && _SafeStr_6566.isSideContentEnabled();
            _loc1_.visible = _SafeStr_6566.isSideContentEnabled();
         }
         var _loc2_:String = "nothing";
         if(_SafeStr_8852 == "wardrobe" || _showWardrobeOnUpdate)
         {
            _loc2_ = "wardrobe";
         }
         if(!_SafeStr_6566.isSideContentEnabled())
         {
            _loc2_ = "nothing";
         }
         if(_SafeStr_6566.hasInvalidClubItems())
         {
            _SafeStr_6566.stripClubItems();
            _SafeStr_6566.disableClubClothing();
         }
         if(_SafeStr_6566.hasInvalidSellableItems())
         {
            _SafeStr_6566.stripInvalidSellableItems();
         }
         setSideContent(_loc2_);
         setViewToCategory(_SafeStr_9087);
      }
      
      public function toggleCategoryView(param1:String, param2:Boolean = false) : void
      {
         if(param2)
         {
         }
         setViewToCategory(param1);
      }
      
      private function toggleWardrobe() : void
      {
         if(_SafeStr_8852 == "wardrobe")
         {
            _showWardrobeOnUpdate = false;
            setSideContent("nothing");
         }
         else
         {
            setSideContent("wardrobe");
         }
      }
      
      private function setSideContent(param1:String) : void
      {
         if(_SafeStr_8852 == param1)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_6569.findChildByName("sideContainer") as _SafeCls_5986;
         if(!_loc2_)
         {
            return;
         }
         switch(param1)
         {
            case "wardrobe":
               var _loc4_:_SafeCls_5959 = _SafeStr_6566.getSideContentWindowContainer("wardrobe");
               break;
            case "nothing":
         }
         var _loc3_:_SafeCls_5959 = _loc2_.removeChildAt(0);
         if(_loc3_)
         {
            _SafeStr_6569.width -= _loc3_.width;
         }
         _loc2_.width = 0;
         _SafeStr_8852 = param1;
         if(_SafeStr_6630)
         {
            var _loc5_:int = 8;
            _SafeStr_6630.content.width = _SafeStr_6569.width + 0;
         }
      }
      
      private function setViewToCategory(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_6569.findChildByName("contentArea") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         effectsParamViewContainer.visible = param1 == "effects";
         collectiblesAvatarInfoContainer.visible = false;
         if("nfts" == param1)
         {
            _showWardrobeOnUpdate = false;
            _SafeStr_6569.findChildByName("wardrobe").disable();
            setSideContent("nothing");
         }
         else
         {
            _SafeStr_6569.findChildByName("wardrobe").enable();
         }
         var _loc4_:_SafeCls_5959 = _loc2_.getChildAt(0);
         _loc2_.removeChild(_loc4_);
         _loc2_.invalidate();
         var _loc3_:_SafeCls_5959 = _SafeStr_6566.getCategoryWindowContainer(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_6714.window.visible = false;
         _loc3_.visible = true;
         _loc2_.addChild(_loc3_);
         _SafeStr_6566.activateCategory(param1);
         _SafeStr_9087 = param1;
         _SafeStr_6896.selector.setSelected(_SafeStr_6896.getTabItemByName(param1));
      }
      
      public function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:String = null;
         var _loc6_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         if(param1.type == "WE_SELECTED")
         {
            _loc3_ = (param2 as ITabContextWindow).selector.getSelected().name;
            if(_loc3_ != _SafeStr_9087)
            {
               _loc6_ = false;
               _loc4_ = false;
               _loc5_ = false;
               if(_loc3_ != "effects" && _loc3_ != "hotlooks")
               {
                  if(_SafeStr_6566.hasNftOutfit() && "nfts" == _loc3_)
                  {
                     _loc5_ = true;
                  }
                  else if(_SafeStr_6566.hasNftOutfit() && _loc3_ != "nfts")
                  {
                     _loc6_ = true;
                  }
                  else if(editor.hasSetNftOutfitInViewer() && _loc3_ != "nfts")
                  {
                     _loc4_ = true;
                  }
               }
               if(_SafeStr_6566.hasNftOutfit() && _loc3_ == "effects")
               {
                  _loc5_ = true;
               }
               _SafeStr_6566.toggleAvatarEditorPage(_loc3_);
               if(_loc6_)
               {
                  _SafeStr_6566.loadFallbackFigure();
               }
               else if(_loc4_)
               {
                  _SafeStr_6566.loadRollbackFigure();
               }
               else if(_loc5_)
               {
                  _SafeStr_6566.loadNftFigure();
               }
            }
         }
         else if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "save":
                  if(!_SafeStr_6566.isDevelopmentEditor() && _SafeStr_6566.hasInvalidSellableItems())
                  {
                     startSellablePurchase();
                     _SafeStr_7203.start();
                     _SafeStr_6569.findChildByName("save").disable();
                     return;
                  }
                  if(!_SafeStr_6566.isDevelopmentEditor() && _SafeStr_6566.hasInvalidClubItems())
                  {
                     _SafeStr_6566.openHabboClubAdWindow();
                     _SafeStr_7203.start();
                     _SafeStr_6569.findChildByName("save").disable();
                     return;
                  }
                  _SafeStr_7203.start();
                  _SafeStr_6569.findChildByName("save").disable();
                  _SafeStr_6566.saveCurrentSelection();
                  _SafeStr_6566.manager.close(_SafeStr_6566.instanceId);
                  break;
               case "cancel":
               case "header_button_close":
                  if(_SafeStr_6566.hasInvalidClubItems())
                  {
                     _SafeStr_6566.stripClubItems();
                     _SafeStr_6566.disableClubClothing();
                  }
                  _SafeStr_6566.manager.close(_SafeStr_6566.instanceId);
                  break;
               case "rotate_avatar":
                  _SafeStr_8229 = _SafeStr_8229 + 1;
                  if(_SafeStr_8229 > 7)
                  {
                     _SafeStr_8229 = 0;
                  }
                  _SafeStr_6566.figureData.direction = _SafeStr_8229;
                  break;
               case "wardrobe":
                  toggleWardrobe();
                  break;
               case "avatar_name_change":
                  if(_SafeStr_8999 != null)
                  {
                     _SafeStr_8999.focus();
                     break;
                  }
                  _SafeStr_8999 = new AvatarEditorNameChangeView(this,_SafeStr_6569.x + _SafeStr_6569.width,_SafeStr_6569.y);
            }
         }
      }
      
      private function startSellablePurchase() : void
      {
         if(_SafeStr_6566.manager.catalog)
         {
            _SafeStr_6566.manager.catalog.openCatalogPage(_SafeStr_6566.manager.getProperty("catalog.clothes.page"));
         }
      }
      
      public function get effectsParamViewContainer() : _SafeCls_5986
      {
         return _SafeCls_5986(_SafeStr_6569.findChildByName("effectParamsContainer"));
      }
      
      public function get collectiblesAvatarInfoContainer() : _SafeCls_5986
      {
         return _SafeCls_5986(_SafeStr_6569.findChildByName("collectible_avatar_info"));
      }
      
      public function getCategoryContainer(param1:String) : _SafeCls_5959
      {
         return _categoryContainers[param1];
      }
      
      public function get gridView() : _SafeCls_6272
      {
         return _SafeStr_6714;
      }
      
      public function getFigureContainer() : _SafeCls_6062
      {
         return _SafeStr_6569.findChildByName("avatarWidget") as _SafeCls_6062;
      }
      
      public function get effectsGridView() : _SafeCls_6272
      {
         return _SafeStr_9976;
      }
      
      public function get editor() : HabboAvatarEditor
      {
         return _SafeStr_6566;
      }
      
      public function get avatarEditorNameChangeView() : AvatarEditorNameChangeView
      {
         return _SafeStr_8999;
      }
      
      public function get currentViewId() : String
      {
         return _SafeStr_9087;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6272 = "_-W"
 * @identifier _SafeStr_6566 = "_-c1h"
 * @identifier _SafeStr_6569 = "_-n1"
 * @identifier _SafeStr_6630 = "_-qi"
 * @identifier _SafeStr_6714 = "_-42u"
 * @identifier _SafeStr_6896 = "_-D2d"
 * @identifier _SafeStr_7203 = "_-02w"
 * @identifier _SafeStr_7391 = "_-M2g"
 * @identifier _SafeStr_7773 = "_-hG"
 * @identifier _SafeStr_8229 = "_-TD"
 * @identifier _SafeStr_8573 = "_-ZB"
 * @identifier _SafeStr_8852 = "_-Ng"
 * @identifier _SafeStr_8999 = "_-L1C"
 * @identifier _SafeStr_9087 = "_-BP"
 * @identifier _SafeStr_9976 = "_-us"
 */
