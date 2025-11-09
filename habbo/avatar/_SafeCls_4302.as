package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar.alias.AssetAliasCollection;
   import com.sulake.habbo.avatar.animation._SafeCls_5989;
   import com.sulake.habbo.avatar.events.LibraryLoadedEvent;
   import com.sulake.habbo.avatar.structure.AvatarStructureDownload;
   import com.sulake.habbo.avatar.structure.IStructureData;
   import com.sulake.habbo.avatar.structure._SafeCls_5976;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure.ISetType;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6039;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6065;
   import com.sulake.habbo.utils.FigureDataContainer;
   import com.sulake.iid.*;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4302 extends _SafeCls_54 implements _SafeCls_4301
   {
      
      private const AVATAR_PLACEHOLDER_FIGURE:String = "hd-99999-99999";
      
      private var _SafeStr_7067:AssetAliasCollection;
      
      private var _SafeStr_6590:AvatarStructure;
      
      private var _SafeStr_3705:String;
      
      private var _petImageListeners:_SafeCls_58;
      
      private var _SafeStr_6727:AvatarAssetDownloadManager;
      
      private var _SafeStr_7061:EffectAssetDownloadManager;
      
      private var _SafeStr_9168:AvatarFigureContainer;
      
      private var _SafeStr_9973:Boolean = false;
      
      private var _SafeStr_9595:Boolean = false;
      
      private var _SafeStr_9958:Boolean = false;
      
      private var _SafeStr_2221:Boolean = false;
      
      private var _inNuxFlow:Boolean;
      
      private var _SafeStr_9600:Boolean;
      
      private var _SafeStr_9160:Boolean;
      
      private var _SafeStr_7328:Array = [];
      
      private var _SafeStr_7815:Array = [];
      
      public function _SafeCls_4302(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55, param4:Boolean = false)
      {
         _inNuxFlow = param4;
         param2 |= 4;
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return _inNuxFlow ? super.dependencies : super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }])]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_3705 = "component";
         _petImageListeners = new _SafeCls_58();
         var _loc1_:XML = <actions><action  id="Default" precedence="1000" state="std" main="1" isdefault="1" geometrytype="vertical" activepartset="figure" assetpartdefinition="std"/>	<!-- baked in actions for snowwar -->
				<action  id="SnowWarRun" state="swrun" precedence="104" main="1" geometrytype="vertical" activepartset="snowwarrun" assetpartdefinition="swrun" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarDieFront" state="swdiefront" precedence="105" main="1" geometrytype="swhorizontal" activepartset="snowwardiefront" assetpartdefinition="swdie" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarDieBack" state="swdieback" precedence="106" main="1" geometrytype="swhorizontal" activepartset="snowwardieback" assetpartdefinition="swdie" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarPick" state="swpick" precedence="107" main="1" geometrytype="vertical" activepartset="snowwarpick" assetpartdefinition="swpick" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarThrow" state="swthrow" precedence="108" main="1" geometrytype="vertical" activepartset="snowwarthrow" assetpartdefinition="swthrow" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx.174,fx175,fx176,dance"/>
			</actions>;
         _SafeStr_6590 = new AvatarStructure(this);
         _SafeStr_6590.initGeometry(assets.hasAsset("HabboAvatarGeometry") ? assets.getAssetByName("HabboAvatarGeometry").content as XML : null);
         _SafeStr_6590.initPartSets(assets.hasAsset("HabboAvatarPartSets") ? assets.getAssetByName("HabboAvatarPartSets").content as XML : null);
         _SafeStr_6590.initActions(assets,_loc1_);
         _SafeStr_6590.initAnimation(assets.hasAsset("HabboAvatarAnimation") ? assets.getAssetByName("HabboAvatarAnimation").content as XML : null);
         _SafeStr_6590.initFigureData(assets.hasAsset("HabboAvatarFigure") ? assets.getAssetByName("HabboAvatarFigure").content as XML : null);
         _SafeStr_7067 = new AssetAliasCollection(this,context.assets as AssetLibraryCollection);
         _SafeStr_7067.init();
         checkIfReady();
      }
      
      private function requestActions() : void
      {
         var _loc3_:String = getProperty("flash.dynamic.avatar.download.url") + "HabboAvatarActions.xml";
         var _loc1_:URLRequest = new URLRequest(_loc3_);
         var _loc2_:AssetLoaderStruct = assets.loadAssetFromFile("HabboAvatarActions",_loc1_,"text/xml");
         _loc2_.addEventListener("AssetLoaderEventComplete",onAvatarActionsLoaded);
      }
      
      private function onAvatarActionsLoaded(param1:Event = null) : void
      {
         if(_SafeStr_6590 == null)
         {
            return;
         }
         var _loc2_:XML = <actions><action  id="Default" precedence="1000" state="std" main="1" isdefault="1" geometrytype="vertical" activepartset="figure" assetpartdefinition="std"/>	<!-- baked in actions for snowwar -->
				<action  id="SnowWarRun" state="swrun" precedence="104" main="1" geometrytype="vertical" activepartset="snowwarrun" assetpartdefinition="swrun" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarDieFront" state="swdiefront" precedence="105" main="1" geometrytype="swhorizontal" activepartset="snowwardiefront" assetpartdefinition="swdie" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarDieBack" state="swdieback" precedence="106" main="1" geometrytype="swhorizontal" activepartset="snowwardieback" assetpartdefinition="swdie" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarPick" state="swpick" precedence="107" main="1" geometrytype="vertical" activepartset="snowwarpick" assetpartdefinition="swpick" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx174,fx175,fx176,dance"/>
				<action  id="SnowWarThrow" state="swthrow" precedence="108" main="1" geometrytype="vertical" activepartset="snowwarthrow" assetpartdefinition="swthrow" startfromframezero="true" prevents="fx.2,fx.3,fx.6,fx.14,fx.15,fx.17,fx.18,fx.19,fx.20,fx.21,fx.22,fx.33,fx.34,fx.35,fx.36,fx.38,fx.39,fx.45,fx.46,fx.48,fx.54,fx.55,fx.56,fx.57,fx.58,fx.69,fx.71,fx.72,fx.89,fx.90,fx.91,fx.92,fx.94,fx.97,fx.100,fx.104,fx.105,fx.107,fx.108,fx.115,fx.116,fx.117,fx.118,fx.119,fx.120,fx.121,fx.122,fx.123,fx.124,fx.125,fx.127,fx.129,fx.130,fx.131,fx.132,fx.134,fx.135,fx.136,fx.137,fx.138,fx.139,fx.140,fx.141,fx.142,fx.143,fx.144,fx.145,fx.146,fx.147,fx.148,fx.149,fx.150,fx.151,fx.152,fx.153,fx.154,fx.155,fx.156,fx.157,fx.158,fx.159,fx.160,fx.161,fx.162,fx.164,fx.165,fx.166,fx167,fx168,fx169,fx170,fx171,fx172,fx173,fx.174,fx175,fx176,dance"/>
			</actions>;
         _SafeStr_6590.updateActions(assets.hasAsset("HabboAvatarActions") ? assets.getAssetByName("HabboAvatarActions").content as XML : _loc2_);
         _SafeStr_9600 = true;
         checkIfReady();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_6590 != null)
         {
            _SafeStr_6590.dispose();
            _SafeStr_6590 = null;
         }
         if(_SafeStr_7067 != null)
         {
            _SafeStr_7067.dispose();
            _SafeStr_7067 = null;
         }
         if(_petImageListeners)
         {
            _petImageListeners.dispose();
            _petImageListeners = null;
         }
         if(_SafeStr_6727)
         {
            _SafeStr_6727.removeEventListener("complete",onAvatarAssetsDownloadManagerReady);
            _SafeStr_6727.dispose();
            _SafeStr_6727 = null;
         }
         if(_SafeStr_7061)
         {
            _SafeStr_7061.removeEventListener("complete",onAvatarAssetsDownloadManagerReady);
            _SafeStr_7061.dispose();
            _SafeStr_7061 = null;
         }
         _SafeStr_7328 = null;
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         var _loc5_:String = null;
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc3_:AvatarStructureDownload = null;
         requestActions();
         if(_SafeStr_6590 != null)
         {
            _loc4_ = getProperty("external.figurepartlist.txt");
            if(assets.hasAsset(_loc4_))
            {
               assets.removeAsset(assets.getAssetByName(_loc4_));
            }
            _loc3_ = new AvatarStructureDownload(assets,_loc4_,_SafeStr_6590.figureData as IStructureData);
            _loc3_.addEventListener("AVATAR_STRUCTURE_DONE",onFigureDataDownloadDone);
            if(_SafeStr_6727 == null)
            {
               _loc2_ = getProperty("flash.dynamic.avatar.download.configuration");
               _loc6_ = getProperty("flash.dynamic.avatar.download.url");
               _loc7_ = getProperty("flash.dynamic.avatar.download.name.template");
               _SafeStr_6727 = new AvatarAssetDownloadManager(this,context.assets,_loc2_,_loc6_,_SafeStr_6590,_loc7_);
               _SafeStr_6727.addEventListener("complete",onAvatarAssetsDownloadManagerReady);
               _SafeStr_6727.addEventListener("LIBRARY_LOADED",onAvatarAssetsLibraryReady);
            }
            if(_SafeStr_7061 == null)
            {
               _loc5_ = getProperty("flash.dynamic.avatar.download.url") + "effectmap.xml";
               _loc6_ = getProperty("flash.dynamic.avatar.download.url");
               _loc7_ = getProperty("flash.dynamic.avatar.download.name.template");
               _SafeStr_7061 = new EffectAssetDownloadManager(context.assets,_loc5_,_loc6_,_SafeStr_6590,_loc7_);
               _SafeStr_7061.addEventListener("complete",onEffectAssetsDownloadManagerReady);
               _SafeStr_7061.addEventListener("LIBRARY_LOADED",onEffectAssetsLibraryReady);
            }
         }
      }
      
      public function onMandatoryLibrariesReady() : void
      {
         _SafeStr_9958 = true;
         checkIfReady();
      }
      
      private function onAvatarAssetsLibraryReady(param1:LibraryLoadedEvent) : void
      {
         _SafeStr_7067.onAvatarAssetsLibraryReady(param1.library);
      }
      
      private function onEffectAssetsLibraryReady(param1:LibraryLoadedEvent) : void
      {
         _SafeStr_7067.onAvatarAssetsLibraryReady(param1.library);
      }
      
      private function onFigureDataDownloadDone(param1:Event = null) : void
      {
         var _loc2_:IAsset = assets.getAssetByName(getProperty("external.figurepartlist.txt"));
         if(_loc2_)
         {
            assets.removeAsset(_loc2_).dispose();
         }
         _SafeStr_9595 = true;
         _SafeStr_6590.init();
         checkIfReady();
      }
      
      private function onAvatarAssetsDownloadManagerReady(param1:Event = null) : void
      {
         _SafeStr_9973 = true;
         checkIfReady();
      }
      
      private function onEffectAssetsDownloadManagerReady(param1:Event = null) : void
      {
         _SafeStr_9160 = true;
         checkIfReady();
      }
      
      public function get effectMap() : Dictionary
      {
         if(_SafeStr_9160)
         {
            return _SafeStr_7061.map;
         }
         return null;
      }
      
      private function checkIfReady() : void
      {
         if(!_SafeStr_2221)
         {
            if(_SafeStr_9958 && _SafeStr_9973 && _SafeStr_9595 && _SafeStr_9600 && _SafeStr_9160)
            {
               _SafeStr_2221 = true;
               this.events.dispatchEvent(new Event("AVATAR_RENDER_READY"));
               purgeInitDownloadBuffer();
            }
         }
      }
      
      private function purgeInitDownloadBuffer() : void
      {
         var _loc1_:_SafeCls_4502 = null;
         if(_SafeStr_7328)
         {
            for each(var _loc2_ in _SafeStr_7328)
            {
               _loc1_ = _loc2_[1];
               if(_loc1_ != null && !_loc1_.disposed)
               {
                  _SafeStr_6727.loadFigureSetData(_loc2_[0] as _SafeCls_6023,_loc1_);
               }
            }
            _SafeStr_7328 = [];
         }
      }
      
      public function createFigureContainer(param1:String) : _SafeCls_6023
      {
         return new AvatarFigureContainer(param1);
      }
      
      public function isFigureReady(param1:_SafeCls_6023) : Boolean
      {
         if(!_SafeStr_6727)
         {
            return false;
         }
         return _SafeStr_6727.isReady(param1);
      }
      
      public function downloadFigure(param1:_SafeCls_6023, param2:_SafeCls_4502) : void
      {
         if(!_SafeStr_6727)
         {
            _SafeStr_7328.push([param1,param2]);
            return;
         }
         _SafeStr_6727.loadFigureSetData(param1,param2);
      }
      
      public function createAvatarImage(param1:String, param2:String, param3:String = null, param4:_SafeCls_4502 = null, param5:_SafeCls_5992 = null) : _SafeCls_5991
      {
         var _loc6_:AvatarImage = null;
         var _loc7_:PlaceholderAvatarImage = null;
         var _loc8_:AvatarFigureContainer = new AvatarFigureContainer(param1);
         if(_SafeStr_6590 == null)
         {
            _SafeStr_7328.push([_loc8_,param4]);
            return null;
         }
         if(!_SafeStr_6727 && _SafeStr_3705 != "local_only")
         {
            _SafeStr_7328.push([_loc8_,param4]);
            return null;
         }
         if(param3)
         {
            validateAvatarFigure(_loc8_,param3);
         }
         if(_SafeStr_3705 == "local_only" || _SafeStr_6727.isReady(_loc8_))
         {
            _loc6_ = new AvatarImage(_SafeStr_6590,_SafeStr_7067,_loc8_,param2,_SafeStr_7061,param5);
            _SafeStr_7815.push(_loc6_);
            return _loc6_;
         }
         if(!_SafeStr_9168)
         {
            _SafeStr_9168 = new AvatarFigureContainer("hd-99999-99999");
         }
         _loc7_ = new PlaceholderAvatarImage(_SafeStr_6590,_SafeStr_7067,_SafeStr_9168,param2,_SafeStr_7061);
         _SafeStr_6727.loadFigureSetData(_loc8_,param4);
         return _loc7_;
      }
      
      public function unregisterImage(param1:AvatarImage) : void
      {
         var _loc2_:int = int(_SafeStr_7815.indexOf(param1));
         if(_loc2_ >= 0)
         {
            _SafeStr_7815.splice(_loc2_,1);
         }
      }
      
      public function getFigureData() : _SafeCls_5976
      {
         if(_SafeStr_6590)
         {
            return _SafeStr_6590.figureData;
         }
         return null;
      }
      
      public function isValidFigureSetForGender(param1:int, param2:String) : Boolean
      {
         var _loc3_:_SafeCls_5976 = getFigureData();
         var _loc4_:_SafeCls_6039 = _loc3_.getFigurePartSet(param1);
         if(_loc4_ != null)
         {
            if(_loc4_.gender.toUpperCase() == "U" || _loc4_.gender.toUpperCase() == param2.toUpperCase())
            {
               return true;
            }
         }
         return false;
      }
      
      public function getFigureStringWithFigureIds(param1:String, param2:String, param3:Vector.<int>) : String
      {
         var _loc6_:FigureDataContainer = new FigureDataContainer();
         _loc6_.loadAvatarData(param1,param2);
         var _loc4_:Vector.<_SafeCls_6039> = resolveFigureSets(param3);
         for each(var _loc5_ in _loc4_)
         {
            _loc6_.savePartData(_loc5_.type,_loc5_.id,_loc6_.getColourIds(_loc5_.type));
         }
         return _loc6_.getFigureString();
      }
      
      private function resolveFigureSets(param1:Vector.<int>) : Vector.<_SafeCls_6039>
      {
         var _loc4_:_SafeCls_6039 = null;
         var _loc2_:_SafeCls_5976 = getFigureData();
         var _loc3_:Vector.<_SafeCls_6039> = new Vector.<_SafeCls_6039>(0);
         for each(var _loc5_ in param1)
         {
            _loc4_ = _loc2_.getFigurePartSet(_loc5_);
            if(_loc4_ != null)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public function getItemIds() : Array
      {
         return _SafeStr_6590.getItemIds();
      }
      
      public function getAnimationManager() : _SafeCls_5989
      {
         if(_SafeStr_6590)
         {
            return _SafeStr_6590.animationManager;
         }
         return null;
      }
      
      public function getMandatoryAvatarPartSetIds(param1:String, param2:int) : Array
      {
         if(_SafeStr_6590)
         {
            return _SafeStr_6590.getMandatorySetTypeIds(param1,param2);
         }
         return null;
      }
      
      public function getAssetByName(param1:String) : IAsset
      {
         return _SafeStr_7067.getAssetByName(param1);
      }
      
      public function get mode() : String
      {
         return _SafeStr_3705;
      }
      
      public function set mode(param1:String) : void
      {
         _SafeStr_3705 = param1;
      }
      
      public function injectFigureData(param1:XML) : void
      {
         if(_SafeStr_6590 != null)
         {
            _SafeStr_6590.injectFigureData(param1);
         }
      }
      
      private function validateAvatarFigure(param1:AvatarFigureContainer, param2:String) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc3_:_SafeCls_5976 = null;
         var _loc7_:_SafeCls_6039 = null;
         var _loc11_:ISetType = null;
         var _loc4_:_SafeCls_6039 = null;
         var _loc9_:_SafeCls_6039 = null;
         if(!_SafeStr_6590)
         {
            ErrorReportStorage.addDebugData("AvatarRenderManager","validateAvatarFigure: structure is null!");
         }
         var _loc6_:Array = _SafeStr_6590.getMandatorySetTypeIds(param2,2);
         if(_loc6_)
         {
            _loc3_ = _SafeStr_6590.figureData;
            if(!_loc3_)
            {
               ErrorReportStorage.addDebugData("AvatarRenderManager","validateAvatarFigure: figureData is null!");
            }
            for each(var _loc8_ in _loc6_)
            {
               if(!param1.hasPartType(_loc8_))
               {
                  _loc7_ = _SafeStr_6590.getDefaultPartSet(_loc8_,param2);
                  if(_loc7_)
                  {
                     param1.updatePart(_loc8_,_loc7_.id,[0]);
                     _loc5_ = true;
                  }
               }
               else
               {
                  _loc11_ = _loc3_.getSetType(_loc8_);
                  if(!_loc11_)
                  {
                     ErrorReportStorage.addDebugData("AvatarRenderManager","validateAvatarFigure: setType is null!");
                  }
                  _loc4_ = _loc11_.getPartSet(param1.getPartSetId(_loc8_));
                  if(!_loc4_)
                  {
                     _loc9_ = _SafeStr_6590.getDefaultPartSet(_loc8_,param2);
                     if(_loc9_)
                     {
                        param1.updatePart(_loc8_,_loc9_.id,[0]);
                        _loc5_ = true;
                     }
                  }
               }
            }
         }
         return !_loc5_;
      }
      
      public function resolveClubLevel(param1:_SafeCls_6023, param2:String, param3:Array = null) : int
      {
         var _loc15_:* = null;
         var _loc9_:ISetType = null;
         var _loc13_:int = 0;
         var _loc12_:_SafeCls_6039 = null;
         var _loc14_:_SafeCls_6065 = null;
         var _loc11_:Array = null;
         var _loc5_:IPartColor = null;
         var _loc6_:int = 0;
         if(!_SafeStr_6590)
         {
            return 0;
         }
         var _loc10_:_SafeCls_5976 = _SafeStr_6590.figureData;
         var _loc4_:Array = param1.getPartTypeIds();
         for each(_loc15_ in _loc4_)
         {
            _loc9_ = _loc10_.getSetType(_loc15_);
            _loc13_ = param1.getPartSetId(_loc15_);
            _loc12_ = _loc9_.getPartSet(_loc13_);
            if(_loc12_ != null)
            {
               _loc6_ = Math.max(_loc12_.clubLevel,_loc6_);
               _loc14_ = _loc10_.getPalette(_loc9_.paletteID);
               _loc11_ = param1.getPartColorIds(_loc15_);
               for each(var _loc7_ in _loc11_)
               {
                  _loc5_ = _loc14_.getColor(_loc7_);
                  _loc6_ = Math.max(_loc5_.clubLevel,_loc6_);
               }
            }
         }
         if(param3 == null)
         {
            param3 = _SafeStr_6590.getBodyPartsUnordered("full");
         }
         for each(var _loc8_ in param3)
         {
            _loc9_ = _loc10_.getSetType(_loc8_);
            if(_loc4_.indexOf(_loc8_) == -1)
            {
               _loc6_ = Math.max(_loc9_.optionalFromClubLevel(param2),_loc6_);
            }
         }
         return _loc6_;
      }
      
      public function resetAssetManager() : void
      {
         _SafeStr_7067.reset();
      }
      
      public function resetAllCaches() : void
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _SafeStr_7815)
         {
            if(_loc1_ && !_loc1_.disposed)
            {
               _loc1_.resetCache();
               _loc2_.push(_loc1_);
            }
         }
         _SafeStr_7815 = _loc2_;
      }
      
      public function purgeAssets() : void
      {
         if(_SafeStr_6727)
         {
            _SafeStr_6727.purge();
         }
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_2221;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4302 = "_-1p"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5976 = "_-M1T"
 * @identifier _SafeCls_5989 = "_-B1U"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeCls_6065 = "_-E1g"
 * @identifier _SafeStr_2221 = "_-II"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_6590 = "_-I1n"
 * @identifier _SafeStr_6727 = "_-N11"
 * @identifier _SafeStr_7061 = "_-z5"
 * @identifier _SafeStr_7067 = "_-E11"
 * @identifier _SafeStr_7328 = "_-9a"
 * @identifier _SafeStr_7815 = "_-YA"
 * @identifier _SafeStr_9160 = "_-L17"
 * @identifier _SafeStr_9168 = "_-v1Q"
 * @identifier _SafeStr_9595 = "_-t15"
 * @identifier _SafeStr_9600 = "_-I2D"
 * @identifier _SafeStr_9958 = "_-Ur"
 * @identifier _SafeStr_9973 = "_-Q1P"
 */
