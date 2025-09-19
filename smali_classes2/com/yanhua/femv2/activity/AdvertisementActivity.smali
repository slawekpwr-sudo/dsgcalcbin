.class public Lcom/yanhua/femv2/activity/AdvertisementActivity;
.super Landroid/app/Activity;
.source "AdvertisementActivity.java"


# instance fields
.field private advertisementbackground:Landroid/widget/ImageView;

.field private animation:Landroid/view/animation/Animation;

.field private count:I

.field private handler:Landroid/os/Handler;

.field private handlerforimg:Landroid/os/Handler;

.field private indexforimg:I

.field private isClick:Z

.field private isactivity:Z

.field private jump:Landroid/widget/TextView;

.field private layou1:Landroid/widget/LinearLayout;

.field private layou2:Landroid/widget/FrameLayout;

.field private mListForadimgs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mListFordrawble:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mapArrayList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/HashMap;",
            ">;"
        }
    .end annotation
.end field

.field private title:Landroid/widget/TextView;

.field private totoaltime:I

.field private urlhand:Ljava/lang/String;

.field yhdelay:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListForadimgs:Ljava/util/ArrayList;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListFordrawble:Ljava/util/ArrayList;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mapArrayList:Ljava/util/List;

    const-string v0, "2"

    .line 48
    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    const-string v0, "https://china.yhstore.net:9903"

    .line 49
    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->urlhand:Ljava/lang/String;

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->totoaltime:I

    .line 51
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isClick:Z

    .line 53
    iput v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    .line 54
    iput v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->indexforimg:I

    .line 58
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isactivity:Z

    .line 185
    new-instance v0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;-><init>(Lcom/yanhua/femv2/activity/AdvertisementActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handler:Landroid/os/Handler;

    .line 208
    new-instance v0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;-><init>(Lcom/yanhua/femv2/activity/AdvertisementActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handlerforimg:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/AdvertisementActivity;I)I
    .locals 0

    .line 40
    iput p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    return p1
.end method

.method static synthetic access$010(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I
    .locals 2

    .line 40
    iget v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    return v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->indexforimg:I

    return p0
.end method

.method static synthetic access$208(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I
    .locals 2

    .line 40
    iget v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->indexforimg:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->indexforimg:I

    return v0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/List;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mapArrayList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handlerforimg:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isactivity:Z

    return p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/activity/AdvertisementActivity;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isactivity:Z

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListFordrawble:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->advertisementbackground:Landroid/widget/ImageView;

    return-object p0
.end method

.method private getimgtxtlist(Ljava/lang/String;)V
    .locals 12

    const-string v0, "="

    const-string v1, "link"

    const-string v2, "url"

    const-string v3, "yhdelay="

    .line 143
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "data"

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/adimg/zh/img.txt"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 144
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/adimg/zh/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "en"

    .line 145
    invoke-virtual {p1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 146
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/adimg/en/img.txt"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 147
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/adimg/en/"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 149
    :cond_0
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 152
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 153
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge p1, v5, :cond_3

    .line 154
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 155
    invoke-virtual {v4, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    .line 156
    invoke-static {v7, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 157
    invoke-virtual {v5, v2, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "/"

    .line 158
    invoke-virtual {v8, v9}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 159
    iget-object v10, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListForadimgs:Ljava/util/ArrayList;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    invoke-static {v7, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 161
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->urlhand:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v1, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-virtual {v7, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "&"

    if-eqz v9, :cond_1

    .line 165
    :try_start_1
    invoke-virtual {v7, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    goto :goto_1

    .line 166
    :cond_1
    invoke-virtual {v8, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 168
    invoke-virtual {v8, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v8, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    .line 170
    :cond_2
    :goto_1
    iget v7, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    iget-object v8, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    iget-object v9, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v7, v8

    iput v7, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->count:I

    const-string v7, "yhdelay"

    .line 171
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    iget-object v10, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->yhdelay:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    iget-object v7, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mapArrayList:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception p1

    .line 176
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handlerforimg:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 178
    const-class v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 179
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->finish()V

    .line 180
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    const p1, 0x7f0c001f

    .line 63
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->setContentView(I)V

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "data"

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "adimg"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isactivity:Z

    .line 67
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->getimgtxtlist(Ljava/lang/String;)V

    const-string v0, "zh"

    .line 68
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "http://usa.yhstore.net"

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->urlhand:Ljava/lang/String;

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 71
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListForadimgs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 73
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListForadimgs:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 75
    iget-object v2, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListFordrawble:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 78
    const-class v2, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p0, v2}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    iget-object v2, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 80
    iget-object v2, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handlerforimg:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 81
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->finish()V

    .line 82
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const v0, 0x7f0904a7

    .line 85
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->title:Landroid/widget/TextView;

    const v0, 0x7f09020f

    .line 86
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->jump:Landroid/widget/TextView;

    const v0, 0x7f09021c

    .line 87
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->layou2:Landroid/widget/FrameLayout;

    const v0, 0x7f09021b

    .line 88
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->layou1:Landroid/widget/LinearLayout;

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->jump:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/activity/AdvertisementActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity$1;-><init>(Lcom/yanhua/femv2/activity/AdvertisementActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090053

    .line 96
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->advertisementbackground:Landroid/widget/ImageView;

    .line 97
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListFordrawble:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->advertisementbackground:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mListFordrawble:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->mapArrayList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v1, "yhdelay"

    .line 100
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 101
    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handlerforimg:Landroid/os/Handler;

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v2, v0

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 103
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->advertisementbackground:Landroid/widget/ImageView;

    new-instance v0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;-><init>(Lcom/yanhua/femv2/activity/AdvertisementActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 138
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity;->isactivity:Z

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 127
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 133
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
