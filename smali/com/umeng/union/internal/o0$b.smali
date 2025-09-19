.class public Lcom/umeng/union/internal/o0$b;
.super Lcom/umeng/union/UMSplashAD;
.source "UMAdSplash.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0;->b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMSplashAD;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private a:Z

.field public final synthetic b:Lcom/umeng/union/internal/p;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:Landroid/graphics/Bitmap;

.field public final synthetic e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic g:Lcom/umeng/union/internal/o0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0;Lcom/umeng/union/internal/p;Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b;->c:Landroid/content/Context;

    iput-object p4, p0, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/umeng/union/internal/o0$b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p6, p0, Lcom/umeng/union/internal/o0$b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Lcom/umeng/union/UMSplashAD;-><init>()V

    return-void
.end method


# virtual methods
.method public disableCountdown()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public disableShake()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public getPrice()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->m()I

    move-result v0

    return v0
.end method

.method public show(Landroid/view/ViewGroup;)V
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const/16 v0, 0x7da

    const-string v1, "Splash"

    const/4 v2, 0x1

    const/4 v11, 0x0

    if-nez v10, :cond_1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "container cant be null."

    aput-object v3, v2, v11

    .line 1
    invoke-static {v1, v2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3
    invoke-virtual/range {p0 .. p0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "show: container cant be null."

    .line 4
    invoke-virtual {v1, v0, v2}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void

    .line 8
    :cond_1
    iget-object v3, v9, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v3}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "load_ts"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 10
    iget-object v3, v9, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v3}, Lcom/umeng/union/internal/p;->h()I

    move-result v3

    int-to-long v3, v3

    cmp-long v7, v5, v3

    if-lez v7, :cond_3

    .line 11
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v3

    iget-object v4, v9, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v7, 0x8b6

    invoke-virtual {v3, v4, v7}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "expose timeout, current:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " config:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v9, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v4}, Lcom/umeng/union/internal/p;->h()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v11

    .line 13
    invoke-static {v1, v2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 15
    invoke-virtual/range {p0 .. p0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 16
    invoke-virtual {v1, v0, v3}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_2
    return-void

    .line 20
    :cond_3
    iget-boolean v3, v9, Lcom/umeng/union/internal/o0$b;->a:Z

    if-eqz v3, :cond_5

    const-string v3, "already called show."

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v11

    .line 22
    invoke-static {v1, v2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 24
    invoke-virtual/range {p0 .. p0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 25
    invoke-virtual {v1, v0, v3}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_4
    return-void

    .line 29
    :cond_5
    iput-boolean v2, v9, Lcom/umeng/union/internal/o0$b;->a:Z

    .line 31
    new-instance v12, Lcom/umeng/union/widget/UMNativeLayout;

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v12, v0}, Lcom/umeng/union/widget/UMNativeLayout;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->c:Landroid/content/Context;

    sget v1, Lcom/umeng/union/R$layout;->umeng_union_splash_layout:I

    invoke-static {v0, v1, v12}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 35
    sget v0, Lcom/umeng/union/R$id;->umeng_splash_image:I

    invoke-virtual {v12, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 36
    iget-object v1, v9, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 38
    invoke-static {}, Lcom/umeng/union/internal/x0;->a()I

    move-result v13

    .line 39
    invoke-static {}, Lcom/umeng/union/internal/x0;->b()I

    move-result v4

    .line 42
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_6

    .line 43
    new-instance v0, Lcom/umeng/union/internal/n0;

    iget-object v1, v9, Lcom/umeng/union/internal/o0$b;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/umeng/union/internal/n0;-><init>(Landroid/content/Context;)V

    move-object v14, v0

    goto :goto_0

    :cond_6
    move-object v14, v6

    .line 48
    :goto_0
    new-instance v15, Lcom/umeng/union/internal/o0$b$a;

    move-object v0, v15

    move-object/from16 v1, p0

    move v2, v13

    move-object/from16 v3, p1

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/umeng/union/internal/o0$b$a;-><init>(Lcom/umeng/union/internal/o0$b;ILandroid/view/ViewGroup;ILcom/umeng/union/internal/n0;)V

    .line 137
    sget v0, Lcom/umeng/union/R$id;->umeng_splash_countdown_tv:I

    invoke-virtual {v12, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    .line 138
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/16 v8, 0x8

    if-eqz v0, :cond_8

    .line 139
    new-instance v0, Lcom/umeng/union/internal/o0$b$b;

    invoke-direct {v0, v9, v10, v12}, Lcom/umeng/union/internal/o0$b$b;-><init>(Lcom/umeng/union/internal/o0$b;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 154
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->o()I

    move-result v0

    int-to-long v2, v0

    .line 155
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->c:Landroid/content/Context;

    sget v1, Lcom/umeng/union/R$string;->umeng_splash_skip_countdown:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    long-to-float v0, v2

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    .line 156
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "s"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    new-instance v6, Lcom/umeng/union/internal/o0$b$c;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object v4, v15

    move-object v11, v6

    move-object v6, v7

    move-object/from16 v7, p1

    move/from16 v16, v13

    const/16 v13, 0x8

    move-object v8, v12

    invoke-direct/range {v0 .. v8}, Lcom/umeng/union/internal/o0$b$c;-><init>(Lcom/umeng/union/internal/o0$b;JLcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V

    .line 183
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v0}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 184
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, v9, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v1}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 186
    :cond_7
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v0, v11}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    goto :goto_1

    :cond_8
    move/from16 v16, v13

    const/16 v13, 0x8

    .line 188
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 189
    iget-object v0, v9, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v0, v6}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 191
    :goto_1
    invoke-virtual {v12, v15}, Lcom/umeng/union/widget/UMNativeLayout;->setOnStatusListener(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    .line 192
    new-instance v0, Lcom/umeng/union/internal/o0$b$d;

    invoke-direct {v0, v9, v15, v10, v12}, Lcom/umeng/union/internal/o0$b$d;-><init>(Lcom/umeng/union/internal/o0$b;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V

    .line 239
    sget v1, Lcom/umeng/union/R$id;->umeng_splash_shake:I

    invoke-virtual {v12, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v14, :cond_9

    .line 241
    new-instance v2, Lcom/umeng/union/internal/o0$b$e;

    invoke-direct {v2, v9, v14, v0, v1}, Lcom/umeng/union/internal/o0$b$e;-><init>(Lcom/umeng/union/internal/o0$b;Lcom/umeng/union/internal/n0;Landroid/view/View$OnClickListener;Landroid/widget/ImageView;)V

    invoke-virtual {v14, v2}, Lcom/umeng/union/internal/n0;->a(Lcom/umeng/union/internal/n0$a;)V

    .line 256
    :cond_9
    iget-object v2, v9, Lcom/umeng/union/internal/o0$b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v2, 0x0

    .line 257
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 259
    :cond_a
    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 261
    :goto_2
    sget v2, Lcom/umeng/union/R$id;->umeng_splash_action:I

    invoke-virtual {v12, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 262
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    new-instance v0, Lcom/umeng/union/internal/o0$b$f;

    move/from16 v1, v16

    invoke-direct {v0, v9, v10, v12, v1}, Lcom/umeng/union/internal/o0$b$f;-><init>(Lcom/umeng/union/internal/o0$b;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;I)V

    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
