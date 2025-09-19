.class public Lcom/yanhua/femv2/activity/ShopActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "ShopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/IRongCloudListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;
    }
.end annotation


# static fields
.field private static final FILE_CHOOSER_RESULT_CODE:I = 0x2710

.field public static final ISPUSHMSG_KEY:Ljava/lang/String; = "ispushmsg"

.field private static final JS_ARG_CONTENT:Ljava/lang/String; = "content"

.field private static final JS_ARG_TITLE:Ljava/lang/String; = "title"

.field private static final JS_ARG_URL:Ljava/lang/String; = "url"

.field public static final LOAD_URL_KEY:Ljava/lang/String; = "load_url_key"

.field private static final PHOTO_CHOOSER_RESULT_CODE:I = 0x2711

.field private static final RONGYUN_LOGIN_REQUEST_CODE:I = 0x2714

.field private static final RONGYUN_LOGIN_RESULT_CODE:I = 0x2713

.field public static countforactivity:I = 0x0

.field public static myNickName:Ljava/lang/String; = ""

.field public static myPhoto:Ljava/lang/String; = ""

.field public static myUserId:Ljava/lang/String; = ""


# instance fields
.field action:Ljava/lang/String;

.field attachType:Ljava/lang/String;

.field buttonTip:Ljava/lang/String;

.field content:Ljava/lang/String;

.field contentType:Ljava/lang/String;

.field conversationType:Ljava/lang/String;

.field private errorLoadLayout:Landroid/widget/LinearLayout;

.field expressPrice:Ljava/lang/String;

.field goodsDesc:Ljava/lang/String;

.field goodsId:Ljava/lang/String;

.field goodsLink:Ljava/lang/String;

.field goodsPic:Ljava/lang/String;

.field goodsTitle:Ljava/lang/String;

.field isSeller:Ljava/lang/String;

.field private isfromadvertisementactivity:Ljava/lang/String;

.field private ispushmsg:Ljava/lang/String;

.field private items:[Ljava/lang/String;

.field language:Ljava/lang/String;

.field link:Ljava/lang/String;

.field private loadUrlStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mCurrentPhotoPath:Ljava/lang/String;

.field private mIsLoadFailed:Z

.field private mLoadUrl:Ljava/lang/String;

.field private mProgressBar:Landroid/widget/ProgressBar;

.field private mWebView:Lwendu/dsbridge/DWebView;

.field mode:Ljava/lang/String;

.field openId:Ljava/lang/String;

.field orderGoodsNum:Ljava/lang/String;

.field orderGoodsPic:Ljava/lang/String;

.field orderId:Ljava/lang/String;

.field orderSn:Ljava/lang/String;

.field orderStatus:Ljava/lang/String;

.field orderTitle:Ljava/lang/String;

.field productPrice:Ljava/lang/String;

.field redirect_url:Ljava/lang/String;

.field private rulString:Ljava/lang/String;

.field shipTitle:Ljava/lang/String;

.field showConfirm:Ljava/lang/String;

.field statusCode:Ljava/lang/String;

.field statusTitle:Ljava/lang/String;

.field targetId:Ljava/lang/String;

.field targetOpenId:Ljava/lang/String;

.field title:Ljava/lang/String;

.field totalPrice:Ljava/lang/String;

.field totalTitle:Ljava/lang/String;

.field private uploadMessage:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private uploadMessageAboveL:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private webViewFullScreenContainer:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 99
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const-string v0, "0"

    .line 108
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->ispushmsg:Ljava/lang/String;

    .line 111
    new-instance v1, Ljava/util/Stack;

    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->loadUrlStack:Ljava/util/Stack;

    const/4 v1, 0x0

    .line 120
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->items:[Ljava/lang/String;

    .line 121
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    const-string v1, ""

    .line 122
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    .line 126
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->isfromadvertisementactivity:Ljava/lang/String;

    .line 445
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mCurrentPhotoPath:Ljava/lang/String;

    .line 714
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->redirect_url:Ljava/lang/String;

    .line 715
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->openId:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->conversationType:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsId:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsTitle:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsDesc:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsPic:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsLink:Ljava/lang/String;

    .line 716
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->statusCode:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->statusTitle:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->link:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderId:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->language:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->content:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->productPrice:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->expressPrice:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->totalPrice:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->isSeller:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderSn:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderTitle:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->shipTitle:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->totalTitle:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->buttonTip:Ljava/lang/String;

    .line 717
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsNum:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderStatus:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsPic:Ljava/lang/String;

    .line 718
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->title:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetOpenId:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mode:Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->showConfirm:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mLoadUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/ShopActivity;)Lwendu/dsbridge/DWebView;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/ShopActivity;->dealwithurl(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/content/Context;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/util/Stack;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->loadUrlStack:Ljava/util/Stack;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/ShopActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->openImageChooserActivity()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mProgressBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessage:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/activity/ShopActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessage:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/ShopActivity;)[Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->items:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->dispatchTakePictureIntent()V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->isfromadvertisementactivity:Ljava/lang/String;

    return-object p0
.end method

.method private createImageFile()Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 447
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 449
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/yanhua-acdp/log/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 450
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 451
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 453
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".jpg"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 454
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mCurrentPhotoPath:Ljava/lang/String;

    return-object v2
.end method

.method private dealwithurl(Ljava/lang/String;I)V
    .locals 6

    :try_start_0
    const-string p2, "&"

    .line 722
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 724
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 725
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    const-string v1, "="

    if-nez v0, :cond_0

    .line 727
    :try_start_1
    aget-object v3, p1, v0

    aget-object v4, p1, v0

    const-string v5, "?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v2

    aget-object v5, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 728
    aget-object v4, p1, v0

    aget-object v5, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 730
    :cond_0
    aget-object v3, p1, v0

    aget-object v4, p1, v0

    invoke-virtual {v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, p2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 731
    aget-object v4, p1, v0

    aget-object v5, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 733
    :goto_1
    invoke-direct {p0, v3, v1}, Lcom/yanhua/femv2/activity/ShopActivity;->setParameterValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string p1, "web_open_action_auth"

    .line 736
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 737
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-nez p1, :cond_3

    .line 738
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f10013d

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 741
    :cond_3
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p2

    new-instance v0, Lcom/yanhua/femv2/activity/ShopActivity$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ShopActivity$7;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-virtual {p1, p2, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserOpenid(ILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto/16 :goto_2

    :cond_4
    const-string p1, "web_open_action_im"

    .line 833
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string p2, "1"

    if-eqz p1, :cond_8

    :try_start_2
    const-string p1, "0"

    .line 834
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 836
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$8;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$8;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto/16 :goto_2

    .line 851
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 854
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$9;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$9;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto/16 :goto_2

    :cond_6
    const-string p1, "2"

    .line 879
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 881
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$10;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$10;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto/16 :goto_2

    :cond_7
    const-string p1, "3"

    .line 907
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 909
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$11;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$11;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto/16 :goto_2

    :cond_8
    const-string p1, "web_open_action_share"

    .line 937
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 938
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string p2, "contentType"

    const-string v0, "title"

    const-string v1, "content"

    const-string v2, "link"

    const-string v3, "action"

    if-eqz p1, :cond_9

    .line 940
    :try_start_3
    new-instance p1, Landroid/content/Intent;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    const-class v5, Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-direct {p1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 941
    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShopActivity;->link:Ljava/lang/String;

    invoke-virtual {p1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 942
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->content:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 943
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 944
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->title:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 945
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 946
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    :cond_9
    const-string p1, "11"

    .line 947
    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 949
    new-instance p1, Landroid/content/Intent;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    const-class v5, Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-direct {p1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 950
    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShopActivity;->link:Ljava/lang/String;

    invoke-virtual {p1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 951
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->content:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 952
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 953
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->title:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 954
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "attachType"

    .line 955
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "goodsId"

    .line 956
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsId:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "goodsTitle"

    .line 957
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsTitle:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "goodsDesc"

    .line 958
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsDesc:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "goodsLink"

    .line 959
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsLink:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "goodsPic"

    .line 960
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsPic:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 961
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 962
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    :cond_a
    const-string p1, "web_open_action_tec_home"

    .line 964
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 966
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/tech/ConversationListForshopActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 967
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 971
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_b
    :goto_2
    return-void
.end method

.method private dispatchTakePictureIntent()V
    .locals 3

    .line 430
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 431
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 435
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->createImageFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 437
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const-string v2, "output"

    .line 440
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/16 v1, 0x2711

    .line 441
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/ShopActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method public static declared-synchronized getPackageName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/yanhua/femv2/activity/ShopActivity;

    monitor-enter v0

    .line 1091
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1092
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 1093
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1095
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p0, 0x0

    .line 1097
    monitor-exit v0

    return-object p0

    :goto_0
    monitor-exit v0

    throw p0
.end method

.method private init()V
    .locals 3

    .line 238
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030007

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->items:[Ljava/lang/String;

    const v0, 0x7f090516

    .line 239
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->webViewFullScreenContainer:Landroid/widget/FrameLayout;

    const v0, 0x7f0903d6

    .line 240
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/ShopActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ShopActivity$2;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090515

    .line 246
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lwendu/dsbridge/DWebView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    const v0, 0x7f090142

    .line 247
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->errorLoadLayout:Landroid/widget/LinearLayout;

    .line 248
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {v0}, Lwendu/dsbridge/DWebView;->getSettings()Lcom/tencent/smtt/sdk/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setDomStorageEnabled(Z)V

    .line 249
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {v0}, Lwendu/dsbridge/DWebView;->getSettings()Lcom/tencent/smtt/sdk/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setJavaScriptEnabled(Z)V

    .line 254
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    new-instance v1, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;Lcom/yanhua/femv2/activity/ShopActivity$1;)V

    invoke-virtual {v0, v1, v2}, Lwendu/dsbridge/DWebView;->addJavascriptObject(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    new-instance v0, Lcom/tencent/smtt/sdk/WebViewClient;

    invoke-direct {v0}, Lcom/tencent/smtt/sdk/WebViewClient;-><init>()V

    .line 256
    new-instance v1, Lcom/yanhua/femv2/activity/ShopActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ShopActivity$3;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    .line 285
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {v2, v0}, Lwendu/dsbridge/DWebView;->setWebViewClient(Lcom/tencent/smtt/sdk/WebViewClient;)V

    .line 286
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {v2, v1}, Lwendu/dsbridge/DWebView;->setWebChromeClient(Lcom/tencent/smtt/sdk/WebChromeClient;)V

    .line 287
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/net/ShareSDKUtils;->prepare(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/WebViewClient;)Lcom/yanhua/femv2/net/ShareSDKUtils;

    .line 288
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->loadHtmlIndex()V

    return-void
.end method

.method private onActivityResultAboveL(IILandroid/content/Intent;)V
    .locals 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x2710

    if-ne p1, v4, :cond_4

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    .line 360
    invoke-virtual {p3}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    .line 361
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 363
    invoke-virtual {p2}, Landroid/content/ClipData;->getItemCount()I

    move-result p3

    new-array p3, p3, [Landroid/net/Uri;

    const/4 v0, 0x0

    .line 364
    :goto_0
    invoke-virtual {p2}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-ge v0, v4, :cond_1

    .line 365
    invoke-virtual {p2, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    .line 366
    invoke-virtual {v4}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v4

    aput-object v4, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move-object p3, v3

    :cond_1
    if-eqz p1, :cond_2

    new-array p2, v2, [Landroid/net/Uri;

    .line 370
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    aput-object p1, p2, v1

    goto :goto_1

    :cond_2
    move-object p2, p3

    goto :goto_1

    :cond_3
    move-object p2, v3

    .line 373
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    invoke-interface {p1, p2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 374
    iput-object v3, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    goto :goto_2

    :cond_4
    const/16 p3, 0x2711

    if-ne p1, p3, :cond_7

    if-ne p2, v0, :cond_5

    .line 377
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mCurrentPhotoPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 378
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    .line 379
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 381
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    new-array p3, v2, [Landroid/net/Uri;

    aput-object p2, p3, v1

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 382
    iput-object v3, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    goto :goto_2

    .line 384
    :cond_5
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mCurrentPhotoPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 385
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 386
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 388
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    invoke-interface {p1, v3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 389
    iput-object v3, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    :cond_7
    :goto_2
    return-void
.end method

.method private openImageChooserActivity()V
    .locals 3

    .line 394
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->items:[Ljava/lang/String;

    new-instance v2, Lcom/yanhua/femv2/activity/ShopActivity$5;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$5;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    .line 395
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/ShopActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ShopActivity$4;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    .line 413
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 426
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private setParameterValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "action"

    .line 979
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 980
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    goto/16 :goto_0

    :cond_0
    const-string v0, "attachType"

    .line 981
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 982
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1
    const-string v0, "openId"

    .line 983
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 984
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->openId:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2
    const-string v0, "conversationType"

    .line 985
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 986
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->conversationType:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3
    const-string v0, "goodsId"

    .line 987
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 988
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsId:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4
    const-string v0, "goodsTitle"

    .line 989
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 990
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsTitle:Ljava/lang/String;

    goto/16 :goto_0

    :cond_5
    const-string v0, "goodsDesc"

    .line 991
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 992
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsDesc:Ljava/lang/String;

    goto/16 :goto_0

    :cond_6
    const-string v0, "goodsPic"

    .line 993
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 994
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsPic:Ljava/lang/String;

    goto/16 :goto_0

    :cond_7
    const-string v0, "goodsLink"

    .line 995
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 996
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsLink:Ljava/lang/String;

    goto/16 :goto_0

    :cond_8
    const-string v0, "statusCode"

    .line 997
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 998
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->statusCode:Ljava/lang/String;

    goto/16 :goto_0

    :cond_9
    const-string v0, "statusTitle"

    .line 999
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1000
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->statusTitle:Ljava/lang/String;

    goto/16 :goto_0

    :cond_a
    const-string v0, "link"

    .line 1001
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1002
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->link:Ljava/lang/String;

    goto/16 :goto_0

    :cond_b
    const-string v0, "orderId"

    .line 1003
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1004
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderId:Ljava/lang/String;

    goto/16 :goto_0

    :cond_c
    const-string v0, "content"

    .line 1005
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1006
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->content:Ljava/lang/String;

    goto/16 :goto_0

    :cond_d
    const-string v0, "productPrice"

    .line 1007
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1008
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->productPrice:Ljava/lang/String;

    goto/16 :goto_0

    :cond_e
    const-string v0, "expressPrice"

    .line 1009
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1010
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->expressPrice:Ljava/lang/String;

    goto/16 :goto_0

    :cond_f
    const-string v0, "totalPrice"

    .line 1011
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1012
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->totalPrice:Ljava/lang/String;

    goto/16 :goto_0

    :cond_10
    const-string v0, "isSeller"

    .line 1013
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1014
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->isSeller:Ljava/lang/String;

    goto/16 :goto_0

    :cond_11
    const-string v0, "orderSn"

    .line 1015
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1016
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderSn:Ljava/lang/String;

    goto/16 :goto_0

    :cond_12
    const-string v0, "orderTitle"

    .line 1017
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1018
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderTitle:Ljava/lang/String;

    goto/16 :goto_0

    :cond_13
    const-string v0, "shipTitle"

    .line 1019
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1020
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->shipTitle:Ljava/lang/String;

    goto/16 :goto_0

    :cond_14
    const-string v0, "totalTitle"

    .line 1021
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1022
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->totalTitle:Ljava/lang/String;

    goto/16 :goto_0

    :cond_15
    const-string v0, "buttonTip"

    .line 1023
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1024
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->buttonTip:Ljava/lang/String;

    goto/16 :goto_0

    :cond_16
    const-string v0, "redirect_url"

    .line 1025
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1026
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->redirect_url:Ljava/lang/String;

    goto :goto_0

    :cond_17
    const-string v0, "targetOpenId"

    .line 1027
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1028
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetOpenId:Ljava/lang/String;

    goto :goto_0

    :cond_18
    const-string v0, "orderGoodsNum"

    .line 1029
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1030
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsNum:Ljava/lang/String;

    goto :goto_0

    :cond_19
    const-string v0, "orderStatus"

    .line 1031
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1032
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderStatus:Ljava/lang/String;

    goto :goto_0

    :cond_1a
    const-string v0, "orderGoodsPic"

    .line 1033
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1034
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsPic:Ljava/lang/String;

    goto :goto_0

    :cond_1b
    const-string v0, "title"

    .line 1035
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1036
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->title:Ljava/lang/String;

    goto :goto_0

    :cond_1c
    const-string v0, "contentType"

    .line 1037
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1038
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->contentType:Ljava/lang/String;

    goto :goto_0

    :cond_1d
    const-string v0, "targetId"

    .line 1039
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1040
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    goto :goto_0

    :cond_1e
    const-string v0, "mode"

    .line 1041
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1042
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mode:Ljava/lang/String;

    goto :goto_0

    :cond_1f
    const-string v0, "showConfirm"

    .line 1043
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    .line 1044
    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->showConfirm:Ljava/lang/String;

    :cond_20
    :goto_0
    return-void
.end method

.method private showDialogForAutoGoShop()V
    .locals 4

    .line 459
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 460
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100066

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 461
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 462
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10029a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 463
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100539

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1000a4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 464
    new-instance v1, Lcom/yanhua/femv2/activity/ShopActivity$6;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/activity/ShopActivity$6;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 302
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public loadHtmlIndex()V
    .locals 2

    const/4 v0, 0x0

    .line 292
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mIsLoadFailed:Z

    .line 293
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 294
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->showDialogForAutoGoShop()V

    goto :goto_0

    .line 296
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lwendu/dsbridge/DWebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 327
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x2714

    if-ne p1, v0, :cond_0

    const/16 v0, 0x2713

    if-ne p2, v0, :cond_0

    const-string p1, "result"

    .line 330
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "ok"

    .line 331
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 332
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 333
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/ShopActivity;->dealwithurl(Ljava/lang/String;I)V

    goto :goto_2

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessage:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/16 v0, 0x2710

    if-ne p1, v0, :cond_5

    const/4 v0, 0x0

    if-eqz p3, :cond_3

    const/4 v1, -0x1

    if-eq p2, v1, :cond_2

    goto :goto_0

    .line 341
    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    goto :goto_1

    :cond_3
    :goto_0
    move-object v1, v0

    .line 342
    :goto_1
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    if-eqz v2, :cond_4

    .line 343
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/ShopActivity;->onActivityResultAboveL(IILandroid/content/Intent;)V

    goto :goto_2

    .line 344
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessage:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_6

    .line 345
    invoke-interface {p1, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 346
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->uploadMessage:Landroid/webkit/ValueCallback;

    goto :goto_2

    :cond_5
    const/16 v0, 0x2711

    if-ne p1, v0, :cond_6

    .line 349
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/ShopActivity;->onActivityResultAboveL(IILandroid/content/Intent;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 482
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->showDialogForAutoGoShop()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 191
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 192
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    const/16 v1, 0x800

    const/16 v2, 0x400

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 195
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 198
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 199
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 131
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0051

    .line 132
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShopActivity;->setContentView(I)V

    const p1, 0x7f0902da

    .line 133
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mProgressBar:Landroid/widget/ProgressBar;

    .line 134
    iput-object p0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mContext:Landroid/content/Context;

    .line 135
    sget p1, Lcom/yanhua/femv2/activity/ShopActivity;->countforactivity:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/yanhua/femv2/activity/ShopActivity;->countforactivity:I

    .line 136
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 138
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x1000000

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 140
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "load_url_key"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mLoadUrl:Ljava/lang/String;

    .line 141
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "isfromadvertisementactivity"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->isfromadvertisementactivity:Ljava/lang/String;

    .line 142
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "ispushmsg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->ispushmsg:Ljava/lang/String;

    .line 143
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->loadUrlStack:Ljava/util/Stack;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->init()V

    .line 145
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 147
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    .line 149
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->rulString:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->dealwithurl(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 206
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    const/4 v0, 0x0

    .line 207
    sput v0, Lcom/yanhua/femv2/activity/ShopActivity;->countforactivity:I

    return-void
.end method

.method public onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onFail(ILjava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/javascript/JSReques2APP;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "utf-8"

    .line 160
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getAction()I

    move-result v1

    const/16 v2, 0xbdf

    if-ne v2, v1, :cond_0

    .line 162
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getReq()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "url"

    .line 163
    invoke-static {v1, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "title"

    .line 165
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 166
    invoke-static {v2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    .line 167
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 168
    invoke-static {v1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 169
    invoke-virtual {p0, p1, v2, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->shareWebpager(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 171
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onMessage(Lio/rong/imlib/model/Message;IZ)V
    .locals 0

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 184
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onPause()V

    .line 186
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 178
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    .line 179
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    const/4 p3, 0x1

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    .line 1052
    instance-of p1, p2, Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 1053
    check-cast p2, Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p3, :cond_1

    .line 1056
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-lez p2, :cond_1

    .line 1061
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    const/4 p1, 0x6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, p3

    new-instance p1, Lcom/yanhua/femv2/activity/ShopActivity$12;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/ShopActivity$12;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    const-string p3, "addValue"

    invoke-virtual {p2, p3, v0, p1}, Lwendu/dsbridge/DWebView;->callHandler(Ljava/lang/String;[Ljava/lang/Object;Lwendu/dsbridge/OnReturnValue;)V

    goto :goto_0

    :cond_0
    if-ne p1, p3, :cond_1

    .line 1072
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public shareWebpager(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 211
    sget-object v0, Lcn/sharesdk/wechat/friends/Wechat;->NAME:Ljava/lang/String;

    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object v0

    .line 212
    new-instance v1, Lcn/sharesdk/framework/Platform$ShareParams;

    invoke-direct {v1}, Lcn/sharesdk/framework/Platform$ShareParams;-><init>()V

    .line 213
    invoke-virtual {v1, p3}, Lcn/sharesdk/framework/Platform$ShareParams;->setText(Ljava/lang/String;)V

    .line 214
    invoke-virtual {v1, p2}, Lcn/sharesdk/framework/Platform$ShareParams;->setTitle(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v1, p1}, Lcn/sharesdk/framework/Platform$ShareParams;->setUrl(Ljava/lang/String;)V

    const/4 p1, 0x4

    .line 216
    invoke-virtual {v1, p1}, Lcn/sharesdk/framework/Platform$ShareParams;->setShareType(I)V

    .line 217
    new-instance p1, Lcom/yanhua/femv2/activity/ShopActivity$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/ShopActivity$1;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 234
    invoke-virtual {v0, v1}, Lcn/sharesdk/framework/Platform;->share(Lcn/sharesdk/framework/Platform$ShareParams;)V

    return-void
.end method

.method public shop_exit(Landroid/view/View;)V
    .locals 0

    .line 322
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ShopActivity;->showDialogForAutoGoShop()V

    return-void
.end method

.method public shop_next(Landroid/view/View;)V
    .locals 0

    .line 306
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->canGoForward()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 307
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->goForward()V

    :cond_0
    return-void
.end method

.method public shop_pre(Landroid/view/View;)V
    .locals 0

    .line 312
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 313
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->goBack()V

    :cond_0
    return-void
.end method

.method public shop_refresh(Landroid/view/View;)V
    .locals 0

    .line 318
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity;->mWebView:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->reload()V

    return-void
.end method
