.class public final Lcom/umeng/message/inapp/UmengCardMessage;
.super Landroid/app/DialogFragment;
.source "UmengCardMessage.java"


# static fields
.field private static final a:Ljava/lang/String;

.field private static final r:I = 0xc


# instance fields
.field private b:Landroid/app/Activity;

.field private c:Lcom/umeng/message/entity/UInAppMessage;

.field private d:Ljava/lang/String;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/view/ViewGroup;

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:Lcom/umeng/message/inapp/UInAppHandler;

.field private l:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

.field private m:Z

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/umeng/message/inapp/UmengCardMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/inapp/UmengCardMessage;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->m:Z

    .line 56
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->n:Z

    .line 57
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->o:Z

    .line 58
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->p:Z

    const-string v0, "16"

    const-string v1, "18"

    .line 60
    filled-new-array {v1, v0, v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->q:[Ljava/lang/String;

    return-void
.end method

.method private a(Z)I
    .locals 0

    return p1
.end method

.method private a()Landroid/view/View;
    .locals 7

    .line 149
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 150
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "#33000000"

    .line 153
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 155
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 157
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, -0x2

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    .line 158
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 161
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v1, v1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1

    .line 162
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->g:I

    iget v5, p0, Lcom/umeng/message/inapp/UmengCardMessage;->h:I

    invoke-direct {v1, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 164
    :cond_1
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 168
    :goto_0
    iget-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {v3, v5}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v3

    .line 169
    iget-object v5, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v5, v6}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v5

    .line 170
    invoke-virtual {v1, v3, v5, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    const/16 v3, 0xd

    .line 171
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 172
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    .line 173
    iget-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 178
    iget-object v2, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v2

    .line 179
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 180
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 181
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 183
    invoke-static {}, Lcom/umeng/message/proguard/l;->a()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 184
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 185
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 187
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v1, v3}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v1

    .line 188
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x5

    invoke-direct {v3, v1, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 189
    new-instance v1, Lcom/umeng/message/widget/UCloseView;

    iget-object v4, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v1, v4}, Lcom/umeng/message/widget/UCloseView;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v1, v3}, Lcom/umeng/message/widget/UCloseView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    iget-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 193
    iget-object v3, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v3, Lcom/umeng/message/inapp/UmengCardMessage$1;

    invoke-direct {v3, p0}, Lcom/umeng/message/inapp/UmengCardMessage$1;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    new-instance v2, Lcom/umeng/message/inapp/UmengCardMessage$2;

    invoke-direct {v2, p0}, Lcom/umeng/message/inapp/UmengCardMessage$2;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {v1, v2}, Lcom/umeng/message/widget/UCloseView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private a(Landroid/graphics/Rect;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 219
    new-instance v1, Landroid/widget/RelativeLayout;

    iget-object v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 220
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "#33000000"

    .line 222
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 224
    invoke-virtual/range {p0 .. p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 227
    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    const/4 v5, 0x5

    const/4 v6, 0x1

    if-ne v2, v6, :cond_1

    .line 228
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v7, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v8, 0x428c0000    # 70.0f

    invoke-static {v7, v8}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v7

    sub-int/2addr v2, v7

    iput v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    .line 229
    iget-object v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v2, v2, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    if-ne v2, v5, :cond_0

    .line 230
    iget v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    div-int/lit8 v2, v2, 0x6

    mul-int/lit8 v2, v2, 0x5

    iput v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    goto :goto_0

    .line 232
    :cond_0
    iget v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    div-int/2addr v2, v4

    mul-int/lit8 v2, v2, 0x3

    iput v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    goto :goto_0

    .line 235
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget-object v7, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v8, 0x42820000    # 65.0f

    invoke-static {v7, v8}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v7

    sub-int/2addr v2, v7

    iput v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    .line 236
    iget v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    div-int/2addr v2, v5

    mul-int/lit8 v2, v2, 0x6

    iput v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    .line 238
    :goto_0
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    iget v5, v0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    iget v7, v0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    invoke-direct {v2, v5, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xd

    .line 239
    invoke-virtual {v2, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 241
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 244
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "#FFFFFF"

    .line 245
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 247
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 249
    iget-object v9, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-static {v9, v10}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v9

    .line 250
    invoke-virtual {v7, v9, v9, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 252
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x11

    .line 254
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 255
    iget-object v12, v0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v12, v12, Lcom/umeng/message/entity/UInAppMessage;->title:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v12, "END"

    .line 257
    invoke-static {v12}, Landroid/text/TextUtils$TruncateAt;->valueOf(Ljava/lang/String;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 258
    iget-object v13, v0, Lcom/umeng/message/inapp/UmengCardMessage;->q:[Ljava/lang/String;

    const/4 v14, 0x0

    aget-object v13, v13, v14

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v13, "#000000"

    .line 259
    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 264
    invoke-virtual {v15, v9, v14, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 265
    iput v4, v15, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 267
    new-instance v7, Landroid/widget/ScrollView;

    iget-object v10, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v7, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v7, v15}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v10, 0x1000000

    .line 269
    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->setScrollBarStyle(I)V

    .line 270
    invoke-virtual {v7, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 272
    new-instance v10, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v10, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 273
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    iget-object v8, v0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v8, v8, Lcom/umeng/message/entity/UInAppMessage;->content:Ljava/lang/String;

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v8, v0, Lcom/umeng/message/inapp/UmengCardMessage;->q:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 277
    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 278
    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 279
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 282
    invoke-virtual {v7, v14}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 283
    iget-object v8, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-static {v8, v4}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v4

    const-string v8, "#D8D8D8"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 284
    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 285
    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 287
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v10, 0x420c0000    # 35.0f

    .line 288
    invoke-static {v8, v10}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v4, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 289
    iget-object v3, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v8, 0x41f00000    # 30.0f

    invoke-static {v3, v8}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v3

    .line 290
    invoke-virtual {v4, v9, v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 291
    new-instance v3, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x11

    .line 293
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 294
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 295
    iget-object v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v2, v2, Lcom/umeng/message/entity/UInAppMessage;->button_text:Ljava/lang/String;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 297
    invoke-static {v12}, Landroid/text/TextUtils$TruncateAt;->valueOf(Ljava/lang/String;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 298
    iget-object v2, v0, Lcom/umeng/message/inapp/UmengCardMessage;->q:[Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v2, v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 299
    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 301
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    invoke-virtual {v1, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 305
    new-instance v2, Lcom/umeng/message/inapp/UmengCardMessage$3;

    invoke-direct {v2, v0}, Lcom/umeng/message/inapp/UmengCardMessage$3;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const-string/jumbo p3, "umeng_custom_card_message"

    .line 318
    invoke-static {p3}, Lcom/umeng/message/proguard/b;->a(Ljava/lang/String;)I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string/jumbo p2, "umeng_card_message_image"

    .line 319
    invoke-static {p2}, Lcom/umeng/message/proguard/b;->b(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    const-string/jumbo p3, "umeng_card_message_ok"

    .line 320
    invoke-static {p3}, Lcom/umeng/message/proguard/b;->b(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    const-string/jumbo v0, "umeng_card_message_close"

    .line 321
    invoke-static {v0}, Lcom/umeng/message/proguard/b;->b(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 322
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 324
    new-instance v1, Lcom/umeng/message/inapp/UmengCardMessage$4;

    invoke-direct {v1, p0}, Lcom/umeng/message/inapp/UmengCardMessage$4;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    new-instance p2, Lcom/umeng/message/inapp/UmengCardMessage$5;

    invoke-direct {p2, p0}, Lcom/umeng/message/inapp/UmengCardMessage$5;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {p3, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    new-instance p2, Lcom/umeng/message/inapp/UmengCardMessage$6;

    invoke-direct {p2, p0}, Lcom/umeng/message/inapp/UmengCardMessage$6;-><init>(Lcom/umeng/message/inapp/UmengCardMessage;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method static synthetic a(Lcom/umeng/message/inapp/UmengCardMessage;)Lcom/umeng/message/entity/UInAppMessage;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    return-object p0
.end method

.method static synthetic a(Lcom/umeng/message/inapp/UmengCardMessage;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->n:Z

    return p1
.end method

.method static synthetic b(Lcom/umeng/message/inapp/UmengCardMessage;)Landroid/app/Activity;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic b(Lcom/umeng/message/inapp/UmengCardMessage;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->p:Z

    return p1
.end method

.method static synthetic c(Lcom/umeng/message/inapp/UmengCardMessage;)Lcom/umeng/message/inapp/UInAppHandler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->k:Lcom/umeng/message/inapp/UInAppHandler;

    return-object p0
.end method

.method static synthetic c(Lcom/umeng/message/inapp/UmengCardMessage;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->o:Z

    return p1
.end method


# virtual methods
.method public a(Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;)V
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->l:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 361
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 362
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 364
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/4 v2, -0x2

    if-ne p1, v0, :cond_0

    .line 365
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 368
    :cond_0
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 371
    :goto_0
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {v0, v1}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v0

    .line 372
    iget-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {v1, v2}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v1

    .line 373
    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    const/16 v0, 0xd

    .line 374
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 375
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->f:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 66
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x2

    const v0, 0x1030006

    .line 67
    invoke-virtual {p0, p1, v0}, Lcom/umeng/message/inapp/UmengCardMessage;->setStyle(II)V

    const/4 p1, 0x1

    .line 68
    invoke-virtual {p0, p1}, Lcom/umeng/message/inapp/UmengCardMessage;->setRetainInstance(Z)V

    .line 71
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    .line 72
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "msg"

    .line 73
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    new-instance v1, Lcom/umeng/message/entity/UInAppMessage;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/umeng/message/entity/UInAppMessage;-><init>(Lorg/json/JSONObject;)V

    iput-object v1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    const-string v0, "label"

    .line 75
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->d:Ljava/lang/String;

    const-string v0, "bitmapByte"

    .line 76
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 78
    array-length v1, p1

    invoke-static {p1, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->e:Landroid/graphics/Bitmap;

    .line 80
    :cond_0
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInAppHandler()Lcom/umeng/message/inapp/UInAppHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->k:Lcom/umeng/message/inapp/UInAppHandler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 85
    :goto_0
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v0, 0x6

    if-ne p1, v0, :cond_2

    .line 87
    :cond_1
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->b()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 89
    iput-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->q:[Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 1

    .line 143
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    const/4 v0, 0x1

    .line 144
    invoke-virtual {p1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    return-object p1
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    .line 96
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 99
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 100
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 101
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 104
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget-object v5, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v6, 0x42820000    # 65.0f

    invoke-static {v5, v6}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->h:I

    .line 105
    iget v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->h:I

    int-to-double v5, v0

    const-wide v7, 0x3ff3333333333333L    # 1.2

    mul-double v5, v5, v7

    double-to-int v0, v5

    iput v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->g:I

    .line 108
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v5, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-static {v5, v6}, Lcom/umeng/message/proguard/m;->a(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    .line 109
    iget v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->i:I

    div-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->j:I

    goto :goto_0

    :cond_0
    move-object v4, v3

    .line 112
    :goto_0
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v0, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    if-eq v0, v2, :cond_5

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v0, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 117
    :cond_1
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v0, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 118
    invoke-direct {p0, p1, p2, p3}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 121
    :cond_2
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 p2, 0x5

    if-eq p1, p2, :cond_3

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 p2, 0x6

    if-ne p1, p2, :cond_4

    :cond_3
    if-eqz v4, :cond_4

    .line 124
    invoke-direct {p0, v4}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Landroid/graphics/Rect;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_4
    return-object v3

    .line 114
    :cond_5
    :goto_1
    invoke-direct {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->a()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 11

    .line 393
    invoke-super {p0}, Landroid/app/DialogFragment;->onDestroy()V

    .line 394
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;

    move-result-object v1

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v2, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v3, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    iget-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->n:Z

    .line 395
    invoke-direct {p0, v0}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Z)I

    move-result v5

    iget-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->p:Z

    .line 396
    invoke-direct {p0, v0}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Z)I

    move-result v8

    iget-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->o:Z

    invoke-direct {p0, v0}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Z)I

    move-result v10

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    .line 394
    invoke-virtual/range {v1 .. v10}, Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;IIIIIIII)V

    const/4 v0, 0x0

    .line 398
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->p:Z

    .line 399
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->n:Z

    .line 400
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->o:Z

    .line 401
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->m:Z

    .line 403
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->l:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

    if-eqz v0, :cond_0

    .line 404
    invoke-interface {v0}, Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;->onClose()V

    :cond_0
    return-void
.end method

.method public onDestroyView()V
    .locals 2

    .line 385
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getRetainInstance()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    invoke-virtual {p0}, Lcom/umeng/message/inapp/UmengCardMessage;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    .line 388
    :cond_0
    invoke-super {p0}, Landroid/app/DialogFragment;->onDestroyView()V

    return-void
.end method

.method public onStart()V
    .locals 11

    .line 133
    invoke-super {p0}, Landroid/app/DialogFragment;->onStart()V

    .line 134
    iget-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->m:Z

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->b:Landroid/app/Activity;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;

    move-result-object v1

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v2, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->c:Lcom/umeng/message/entity/UInAppMessage;

    iget v3, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v1 .. v10}, Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;IIIIIIII)V

    :cond_0
    const/4 v0, 0x1

    .line 138
    iput-boolean v0, p0, Lcom/umeng/message/inapp/UmengCardMessage;->m:Z

    return-void
.end method
