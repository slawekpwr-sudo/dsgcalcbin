.class public Lcom/yanhua/femv2/activity/tech/TranslateActivity;
.super Landroid/app/Activity;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# static fields
.field public static final RESEND_FILE_PATH:Ljava/lang/String; = "resend_file_path"

.field public static final RESEND_TARGET_ID:Ljava/lang/String; = "resend_target_id"

.field public static final RESEND_TEXT:Ljava/lang/String; = "resend_text"

.field public static final RESEND_TYPE:Ljava/lang/String; = "resend_type"

.field public static final RESEND_TYPE_FILE:I = 0x2

.field public static final RESEND_TYPE_IMG:I = 0x1

.field public static final RESEND_TYPE_TXT:I


# instance fields
.field final MULTISELECT:I

.field final RADIO:I

.field final SEND:I

.field adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

.field btnFunction:I

.field filterEt:Lcom/yanhua/femv2/ui/SearchEditText;

.field functionBtn:Landroid/widget/Button;

.field imgAdapter:Lcom/yanhua/femv2/adapter/ImageItemAdapter;

.field imgDialog:Landroid/app/Dialog;

.field loadDialog:Landroid/app/Dialog;

.field mContext:Landroid/content/Context;

.field mFriendList:Landroid/widget/ListView;

.field map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field multiDialog:Landroid/app/Dialog;

.field private resendFilePath:Ljava/lang/String;

.field private resendTargetId:Ljava/lang/String;

.field private resendText:Ljava/lang/String;

.field private resendType:I

.field sendCount:I

.field settingImg:Landroid/widget/ImageView;

.field temp:Lio/rong/message/ImageMessage;

.field tipDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->RADIO:I

    const/4 v1, 0x1

    .line 68
    iput v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->MULTISELECT:I

    const/4 v1, 0x2

    .line 69
    iput v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->SEND:I

    .line 72
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->btnFunction:I

    .line 73
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->map:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showLoadDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->closeDialog()V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showTip()V

    return-void
.end method

.method private closeDialog()V
    .locals 1

    .line 363
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 364
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 365
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private getFriendList()V
    .locals 0

    return-void
.end method

.method private showLoadDialog()V
    .locals 4

    .line 347
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->closeDialog()V

    .line 348
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b1

    .line 350
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0901b0

    .line 351
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f100414

    .line 352
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 354
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 355
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070496

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 356
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070b38

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 357
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 358
    invoke-virtual {v2}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 359
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showMultiSelectSendDialog(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TranslateInfo;",
            ">;)V"
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 210
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    .line 212
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    .line 213
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c0098

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901bd

    .line 214
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    const v2, 0x7f0900db

    .line 215
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f0900af

    .line 216
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 217
    new-instance v4, Lcom/yanhua/femv2/activity/tech/TranslateActivity$1;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f09040d

    .line 223
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 224
    new-instance v4, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    invoke-direct {v4, p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Ljava/util/List;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 266
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgAdapter:Lcom/yanhua/femv2/adapter/ImageItemAdapter;

    invoke-virtual {v3, p1}, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->setData(Ljava/util/List;)V

    .line 267
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgAdapter:Lcom/yanhua/femv2/adapter/ImageItemAdapter;

    invoke-virtual {v1, p1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 268
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {p1}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 269
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 270
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 271
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07053d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, -0x2

    .line 272
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 273
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 274
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showSendImgDialog(Lcom/yanhua/femv2/model/tech/TranslateInfo;)V
    .locals 4

    .line 279
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 281
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    .line 284
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    .line 285
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c0094

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900af

    .line 286
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 287
    new-instance v2, Lcom/yanhua/femv2/activity/tech/TranslateActivity$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f09040d

    .line 293
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 295
    new-instance v2, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Lcom/yanhua/femv2/model/tech/TranslateInfo;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901be

    .line 326
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 327
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v2

    .line 328
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getIcon()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/yanhua/femv2/utils/URLUtil;->getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v2

    const v3, 0x7f0e005f

    .line 329
    invoke-virtual {v2, v3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v2

    .line 330
    invoke-virtual {v2, v3}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v2

    .line 331
    invoke-virtual {v2, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    const v1, 0x7f090282

    .line 333
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 334
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getNickName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900db

    .line 335
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 336
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {v1}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 337
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 338
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 339
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 340
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07053d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, -0x2

    .line 341
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 342
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showTip()V
    .locals 4

    .line 371
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 372
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 373
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    .line 375
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1100cc

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 377
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f100411

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 378
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 379
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f100539

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0900aa

    .line 380
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 381
    new-instance v2, Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 389
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 390
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 391
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070496

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 392
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 393
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 394
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 395
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 400
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getBtnFunction()I
    .locals 1

    .line 132
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->btnFunction:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 137
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09018f

    if-eq p1, v0, :cond_1

    const v0, 0x7f09041d

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->finish()V

    goto/16 :goto_1

    .line 142
    :cond_1
    iget p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->btnFunction:I

    const/4 v0, 0x1

    if-nez p1, :cond_2

    .line 143
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    const v1, 0x7f1002a3

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 144
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->setBtnFunction(I)V

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->setMultiselect(Z)V

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->notifyDataSetChanged()V

    goto :goto_1

    :cond_2
    if-ne p1, v0, :cond_3

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    const v0, 0x7f10023f

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 149
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->setBtnFunction(I)V

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->setMultiselect(Z)V

    .line 151
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->notifyDataSetChanged()V

    goto :goto_1

    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_6

    .line 154
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 156
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 157
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 158
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object v1

    .line 159
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 162
    :cond_5
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showMultiSelectSendDialog(Ljava/util/List;)V

    :cond_6
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 90
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005a

    .line 91
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->setContentView(I)V

    .line 92
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "resend_type"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->resendType:I

    .line 93
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "resend_target_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->resendTargetId:Ljava/lang/String;

    .line 94
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "resend_file_path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->resendFilePath:Ljava/lang/String;

    .line 95
    iget p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->resendType:I

    if-nez p1, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "resend_text"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->resendText:Ljava/lang/String;

    .line 98
    :cond_0
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    .line 99
    new-instance p1, Lcom/yanhua/femv2/adapter/TranslateAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/adapter/TranslateAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    .line 100
    new-instance p1, Lcom/yanhua/femv2/adapter/ImageItemAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/adapter/ImageItemAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgAdapter:Lcom/yanhua/femv2/adapter/ImageItemAdapter;

    .line 101
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->settingImg:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mFriendList:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 105
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mFriendList:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 106
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "CONTENT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/message/ImageMessage;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    .line 107
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getFriendList()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 171
    iget p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->btnFunction:I

    if-nez p1, :cond_0

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object p1

    .line 174
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showSendImgDialog(Lcom/yanhua/femv2/model/tech/TranslateInfo;)V

    goto/16 :goto_2

    .line 177
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->map:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p4, 0x0

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/Map$Entry;

    .line 178
    invoke-interface {p5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Boolean;

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p5

    if-eqz p5, :cond_1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_2
    const/16 p1, 0x8

    if-ne p4, p1, :cond_3

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mContext:Landroid/content/Context;

    const-string p2, "\u6700\u591a\u9009\u4e5d\u4e2a\u597d\u53cb\u53d1\u9001"

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 187
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object p1

    .line 188
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck()Z

    move-result p4

    const/4 p5, 0x1

    xor-int/2addr p4, p5

    invoke-virtual {p1, p4}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->setCheck(Z)V

    .line 189
    iget-object p4, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->adapter:Lcom/yanhua/femv2/adapter/TranslateAdapter;

    invoke-virtual {p4}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->notifyDataSetChanged()V

    .line 190
    iget-object p4, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->map:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->map:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 192
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_4

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    if-lez p2, :cond_6

    .line 197
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const p4, 0x7f10040c

    invoke-virtual {p0, p4}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "("

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    .line 198
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->setBtnFunction(I)V

    goto :goto_2

    .line 200
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    const p2, 0x7f10023f

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 201
    invoke-virtual {p0, p5}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->setBtnFunction(I)V

    :goto_2
    return-void
.end method

.method public setBtnFunction(I)V
    .locals 0

    .line 128
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->btnFunction:I

    return-void
.end method
