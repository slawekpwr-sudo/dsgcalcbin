.class public Lcom/umeng/union/internal/m0;
.super Ljava/lang/Object;
.source "UMAdNotificationHelper.java"


# static fields
.field private static a:I = 0x0

.field private static b:I = 0x0

.field private static c:F = -1.0f

.field private static d:F = -1.0f

.field private static e:I


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()I
    .locals 1

    .line 1
    sget v0, Lcom/umeng/union/internal/m0;->b:I

    return v0
.end method

.method private static a(Landroid/content/Context;)I
    .locals 2

    const/4 v0, -0x1

    .line 126
    :try_start_0
    sget-object v1, Lcom/umeng/union/UMUnionConstants;->sNotificationSmallIcon:Ljava/lang/String;

    invoke-static {v1}, Lcom/umeng/union/internal/l;->a(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->icon:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 131
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return v0
.end method

.method public static a(Landroid/content/Context;Lcom/umeng/union/UMAdStyle;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/app/Notification;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const/4 v5, 0x0

    .line 7
    :try_start_0
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v7, 0x1a

    const-string v8, "banner"

    if-lt v6, v7, :cond_0

    .line 8
    :try_start_1
    new-instance v7, Landroid/app/Notification$Builder;

    invoke-direct {v7, v0, v8}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 10
    :cond_0
    new-instance v7, Landroid/app/Notification$Builder;

    invoke-direct {v7, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 12
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/umeng/union/internal/m0;->a(Landroid/content/Context;)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_1

    return-object v5

    .line 16
    :cond_1
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 17
    invoke-virtual {v7, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 18
    invoke-virtual {v7, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    const/4 v9, 0x1

    .line 19
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    const/16 v10, 0x14

    const/4 v11, 0x0

    if-lt v6, v10, :cond_3

    .line 21
    invoke-static {}, Lcom/umeng/union/internal/g;->b()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 22
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 23
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    goto :goto_1

    .line 25
    :cond_2
    invoke-virtual {v7, v11}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 26
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    :cond_3
    :goto_1
    const/16 v8, 0x15

    if-lt v6, v8, :cond_4

    .line 30
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 32
    :cond_4
    sget v8, Lcom/umeng/union/R$layout;->umeng_union_notification_layout:I

    .line 33
    sget v9, Lcom/umeng/union/R$id;->u_push_notification_top:I

    .line 34
    sget v10, Lcom/umeng/union/R$id;->u_push_notification_icon:I

    .line 35
    sget v12, Lcom/umeng/union/R$id;->u_push_notification_title:I

    .line 36
    sget v13, Lcom/umeng/union/R$id;->u_push_notification_content:I

    .line 37
    sget v14, Lcom/umeng/union/R$id;->u_push_notification_banner_image:I

    .line 39
    new-instance v15, Landroid/widget/RemoteViews;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v15, v5, v8}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 41
    invoke-static/range {p0 .. p0}, Lcom/umeng/union/internal/m0;->b(Landroid/content/Context;)V

    const/16 v5, 0x10

    const/high16 v16, -0x40800000    # -1.0f

    if-lt v6, v5, :cond_6

    .line 43
    invoke-static {}, Lcom/umeng/union/internal/m0;->d()F

    move-result v5

    .line 44
    invoke-static {}, Lcom/umeng/union/internal/m0;->b()F

    move-result v11

    cmpl-float v17, v5, v16

    if-eqz v17, :cond_5

    const/4 v0, 0x0

    .line 46
    invoke-virtual {v15, v12, v0, v5}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    cmpl-float v5, v11, v16

    if-eqz v5, :cond_6

    .line 49
    invoke-virtual {v15, v13, v0, v11}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 53
    :cond_6
    invoke-static {}, Lcom/umeng/union/internal/m0;->c()I

    move-result v0

    .line 54
    invoke-static {}, Lcom/umeng/union/internal/m0;->a()I

    move-result v5

    .line 55
    invoke-virtual {v15, v12, v0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 56
    invoke-virtual {v15, v13, v5}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 59
    sget-object v11, Lcom/umeng/union/UMAdStyle;->b:Lcom/umeng/union/UMAdStyle;

    move/from16 v17, v9

    const/16 v9, 0x8

    if-ne v1, v11, :cond_7

    .line 60
    invoke-virtual {v15, v10, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 61
    invoke-virtual {v15, v14, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 62
    invoke-virtual {v15, v12, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 63
    invoke-virtual {v15, v13, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v7, v15}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 65
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0

    :goto_3
    move-object v5, v0

    goto/16 :goto_6

    .line 67
    :cond_7
    sget-object v11, Lcom/umeng/union/UMAdStyle;->d:Lcom/umeng/union/UMAdStyle;

    if-ne v1, v11, :cond_9

    if-nez v4, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 71
    :cond_8
    invoke-virtual {v15, v14, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 72
    invoke-virtual {v15, v12, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v15, v13, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 74
    invoke-virtual {v15, v10, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 75
    invoke-virtual {v7, v15}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 76
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0

    goto :goto_3

    .line 78
    :cond_9
    sget-object v11, Lcom/umeng/union/UMAdStyle;->c:Lcom/umeng/union/UMAdStyle;

    if-ne v1, v11, :cond_11

    if-nez v4, :cond_a

    const/4 v1, 0x0

    return-object v1

    .line 82
    :cond_a
    invoke-virtual {v15, v10, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 83
    invoke-virtual {v15, v14, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 84
    invoke-virtual {v15, v12, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 85
    invoke-virtual {v15, v13, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 86
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 87
    invoke-virtual {v15, v13, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 89
    :cond_b
    invoke-virtual {v7, v15}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    const/16 v1, 0x18

    if-lt v6, v1, :cond_f

    .line 91
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6, v8}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 92
    invoke-virtual {v1, v10, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    const/4 v6, 0x0

    .line 93
    invoke-virtual {v1, v14, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 94
    invoke-virtual {v1, v12, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 95
    invoke-virtual {v1, v13, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 96
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 97
    invoke-virtual {v1, v13, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 99
    :cond_c
    invoke-virtual {v1, v14, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 100
    invoke-static {}, Lcom/umeng/union/internal/m0;->d()F

    move-result v2

    .line 101
    invoke-static {}, Lcom/umeng/union/internal/m0;->b()F

    move-result v3

    cmpl-float v4, v2, v16

    if-eqz v4, :cond_d

    const/4 v4, 0x0

    .line 103
    invoke-virtual {v1, v12, v4, v2}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    goto :goto_4

    :cond_d
    const/4 v4, 0x0

    :goto_4
    cmpl-float v2, v3, v16

    if-eqz v2, :cond_e

    .line 106
    invoke-virtual {v1, v13, v4, v3}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 108
    :cond_e
    invoke-virtual {v1, v12, v0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 109
    invoke-virtual {v1, v13, v5}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 110
    invoke-virtual {v7, v1}, Landroid/app/Notification$Builder;->setCustomBigContentView(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    goto :goto_5

    :cond_f
    const/16 v0, 0x10

    if-lt v6, v0, :cond_10

    .line 112
    new-instance v0, Landroid/app/Notification$BigPictureStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigPictureStyle;-><init>()V

    .line 113
    invoke-virtual {v0, v4}, Landroid/app/Notification$BigPictureStyle;->bigPicture(Landroid/graphics/Bitmap;)Landroid/app/Notification$BigPictureStyle;

    .line 114
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 116
    :cond_10
    :goto_5
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0

    goto/16 :goto_3

    .line 118
    :cond_11
    sget-object v0, Lcom/umeng/union/UMAdStyle;->a:Lcom/umeng/union/UMAdStyle;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne v1, v0, :cond_13

    if-nez v4, :cond_12

    const/4 v0, 0x0

    return-object v0

    :cond_12
    move/from16 v1, v17

    const/4 v0, 0x0

    .line 122
    :try_start_3
    invoke-virtual {v15, v1, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 123
    invoke-virtual {v15, v14, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 124
    invoke-virtual {v7, v15}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 125
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto/16 :goto_3

    :catchall_0
    :goto_6
    move-object v0, v5

    goto :goto_7

    :catchall_1
    :cond_13
    const/4 v0, 0x0

    :catchall_2
    :goto_7
    return-object v0
.end method

.method private static a(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-static {p0}, Lcom/umeng/union/internal/m0;->b(Landroid/view/View;)V

    .line 3
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 4
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 5
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 6
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/union/internal/m0;->a(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static b()F
    .locals 1

    .line 1
    sget v0, Lcom/umeng/union/internal/m0;->d:F

    return v0
.end method

.method private static b(Landroid/content/Context;)V
    .locals 2

    .line 2
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/m0;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x22000001

    .line 3
    sput v0, Lcom/umeng/union/internal/m0;->e:I

    goto :goto_0

    :cond_0
    const/high16 v0, -0x22000000

    .line 5
    sput v0, Lcom/umeng/union/internal/m0;->e:I

    .line 7
    :goto_0
    sget v0, Lcom/umeng/union/internal/m0;->e:I

    sput v0, Lcom/umeng/union/internal/m0;->a:I

    .line 8
    sput v0, Lcom/umeng/union/internal/m0;->b:I

    .line 9
    invoke-static {p0}, Lcom/umeng/union/internal/m0;->c(Landroid/content/Context;)V

    .line 10
    sget v0, Lcom/umeng/union/internal/m0;->a:I

    sget v1, Lcom/umeng/union/internal/m0;->e:I

    if-eq v0, v1, :cond_1

    sget v0, Lcom/umeng/union/internal/m0;->b:I

    if-ne v0, v1, :cond_2

    .line 11
    :cond_1
    invoke-static {p0}, Lcom/umeng/union/internal/m0;->d(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method private static b(Landroid/view/View;)V
    .locals 2

    .line 12
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 13
    check-cast p0, Landroid/widget/TextView;

    .line 14
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/umeng/union/internal/m0;->a:I

    sget v1, Lcom/umeng/union/internal/m0;->e:I

    if-ne v0, v1, :cond_0

    .line 15
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    sput v0, Lcom/umeng/union/internal/m0;->a:I

    .line 16
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    sput v0, Lcom/umeng/union/internal/m0;->c:F

    .line 18
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/umeng/union/internal/m0;->b:I

    sget v1, Lcom/umeng/union/internal/m0;->e:I

    if-ne v0, v1, :cond_1

    .line 19
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    sput v0, Lcom/umeng/union/internal/m0;->b:I

    .line 20
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p0

    sput p0, Lcom/umeng/union/internal/m0;->d:F

    :cond_1
    return-void
.end method

.method public static c()I
    .locals 1

    .line 1
    sget v0, Lcom/umeng/union/internal/m0;->a:I

    return v0
.end method

.method private static c(Landroid/content/Context;)V
    .locals 4

    .line 2
    :try_start_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "0"

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    const-string v1, "1"

    .line 4
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-lt v1, v2, :cond_0

    const-string v3, "2"

    .line 6
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    :cond_0
    const/16 v3, 0x18

    if-lt v1, v3, :cond_1

    .line 11
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->createContentView()Landroid/widget/RemoteViews;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v0

    goto :goto_0

    :cond_1
    if-lt v1, v2, :cond_2

    .line 13
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v0}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v0

    goto :goto_0

    .line 15
    :cond_2
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v0}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v0

    :goto_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    return-void

    .line 20
    :cond_3
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 21
    invoke-static {p0}, Lcom/umeng/union/internal/m0;->a(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static d()F
    .locals 1

    .line 1
    sget v0, Lcom/umeng/union/internal/m0;->c:F

    return v0
.end method

.method private static d(Landroid/content/Context;)V
    .locals 3

    .line 2
    :try_start_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "0"

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    const-string v1, "1"

    .line 4
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    .line 8
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->createContentView()Landroid/widget/RemoteViews;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    if-lt v1, v2, :cond_1

    .line 10
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    goto :goto_0

    .line 12
    :cond_1
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 17
    :cond_2
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p0, v1}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 18
    invoke-static {p0}, Lcom/umeng/union/internal/m0;->a(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static e()Z
    .locals 2

    .line 1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
