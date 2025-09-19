.class public Lcom/yanhua/femv2/activity/UserFileActivity;
.super Landroid/app/Activity;
.source "UserFileActivity.java"


# static fields
.field private static final ACTIVITY_REQ_FILE_MANAGER:I = 0x64

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private RelationPath:Ljava/lang/String;

.field private isUserFile:Ljava/lang/String;

.field private pageItemListShow:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    const-string v0, ""

    .line 55
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->RelationPath:Ljava/lang/String;

    const-string v0, "isUserFile"

    .line 56
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->isUserFile:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/UserFileActivity;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->showFileManager(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->RelationPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->isUserFile:Ljava/lang/String;

    return-object p0
.end method

.method private initView()V
    .locals 10

    const-string v0, "isn"

    const v1, 0x7f09005e

    .line 120
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UserFileActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 121
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UserFileActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0e0057

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UserFileActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 122
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->generalFtpFilePathDesc()V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "cache"

    .line 123
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "ftpPath.json"

    aput-object v4, v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 124
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 126
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "ATmatch"

    .line 127
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 128
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 129
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_2

    const/4 v6, 0x0

    .line 130
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_1

    .line 131
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 132
    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v2

    .line 133
    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v9, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 134
    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-nez v9, :cond_0

    .line 136
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 137
    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    :cond_0
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 141
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v1

    invoke-virtual {v1, v5}, Lcom/yanhua/femv2/support/MenuManager;->setDirTypeListMap(Ljava/util/Map;)V

    .line 143
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/support/MenuManager;->getMainPageList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 144
    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v2

    if-lez v2, :cond_5

    .line 145
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 146
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 147
    invoke-virtual {v6}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 148
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    const-string v2, "ic"

    .line 154
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 155
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_7

    if-eqz v1, :cond_7

    .line 156
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 157
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v3

    const-string v5, "Business"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 158
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 163
    :cond_7
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 164
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_8

    .line 165
    new-instance v1, Lcom/yanhua/femv2/model/other/FunctionItem;

    const-string v3, "isn"

    const-string v2, "js_files"

    .line 166
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "data"

    const-wide/16 v8, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 167
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->setKey(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    :cond_8
    sget-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u529f\u80fd  pageItemListShow :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_9

    const v0, 0x7f090197

    .line 172
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UserFileActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 173
    new-instance v1, Lcom/yanhua/femv2/adapter/FunctionAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->pageItemListShow:Ljava/util/List;

    invoke-direct {v1, p0, v2}, Lcom/yanhua/femv2/adapter/FunctionAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 175
    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 176
    new-instance v2, Lcom/yanhua/femv2/activity/UserFileActivity$2;

    invoke-direct {v2, p0, v1}, Lcom/yanhua/femv2/activity/UserFileActivity$2;-><init>(Lcom/yanhua/femv2/activity/UserFileActivity;Lcom/yanhua/femv2/adapter/FunctionAdapter;)V

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    goto :goto_3

    .line 239
    :cond_9
    sget-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u6ca1\u6709\u7528\u6237\u6570\u636e"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 244
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 245
    sget-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u751f\u6210\u663e\u793a\u754c\u9762\u6570\u636e\u6709\u5f02\u5e38"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 249
    :cond_a
    sget-object v0, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u63cf\u8ff0\u7528\u6237\u6587\u4ef6\u7684\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method private showFileManager(Ljava/lang/String;)V
    .locals 4

    .line 254
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 255
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "is_hide_btm_input_layout"

    const/4 v3, 0x1

    .line 256
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "type"

    const/4 v3, 0x0

    .line 257
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "def_file_path"

    .line 258
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 p1, 0x64

    .line 260
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 116
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 v0, 0x64

    if-ne v0, p1, :cond_0

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    if-eqz p3, :cond_0

    const-string v0, "ret_file_path"

    .line 69
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 71
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "FILESAVEPATH"

    .line 72
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 73
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 77
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UserFileActivity;->finish()V

    return-void
.end method

.method public onClickRightImgView(Landroid/view/View;)V
    .locals 5

    .line 84
    sget-object p1, Lcom/yanhua/femv2/activity/UserFileActivity;->TAG:Ljava/lang/String;

    const-string v0, "onClickRightImgView"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 88
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UserFileActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030032

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 89
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 90
    new-instance v4, Lme/kareluo/ui/OptionMenu;

    invoke-direct {v4, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 92
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 93
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 94
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    const/4 p1, 0x1

    .line 95
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const p1, 0x7f09005e

    .line 96
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 97
    new-instance p1, Lcom/yanhua/femv2/activity/UserFileActivity$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/UserFileActivity$1;-><init>(Lcom/yanhua/femv2/activity/UserFileActivity;)V

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0062

    .line 60
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 61
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1005aa

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 62
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UserFileActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "RelationPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity;->RelationPath:Ljava/lang/String;

    .line 63
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UserFileActivity;->initView()V

    return-void
.end method
