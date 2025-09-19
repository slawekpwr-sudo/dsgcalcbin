.class public Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;
.super Landroid/app/Activity;
.source "ResetAvatarActivity.java"


# static fields
.field public static final AVATAR_PATH:Ljava/lang/String; = "avatar_path"


# instance fields
.field private final MAX_SIZE:I

.field private final MAX_WIDTH:I

.field private avatarPath:Ljava/lang/String;

.field private cropImageView:Lcom/edmodo/cropper/CropImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const v0, 0x19000

    .line 28
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->MAX_SIZE:I

    const/16 v0, 0xc8

    .line 29
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->MAX_WIDTH:I

    return-void
.end method

.method private matrixScale(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 7

    if-lez p2, :cond_1

    if-gtz p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p2, p2, v0

    .line 137
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    int-to-float p3, p3

    mul-float p3, p3, v0

    .line 138
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    .line 139
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 140
    invoke-virtual {v5, p2, p3}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 141
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method private writeBmp2Storage(Landroid/graphics/Bitmap;)V
    .locals 17

    move-object/from16 v1, p0

    const-string v2, "avatar.jpg"

    const-string v0, "temp"

    .line 74
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 75
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->isFolderExist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    :cond_0
    const/4 v4, 0x2

    new-array v0, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v3, v0, v5

    const-string v6, "avatar.tem"

    const/4 v7, 0x1

    aput-object v6, v0, v7

    .line 80
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 84
    :try_start_0
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_1

    new-array v0, v4, [Ljava/lang/String;

    aput-object v3, v0, v5

    .line 86
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v7

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    :cond_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 91
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    const/16 v9, 0xc8

    invoke-static {v9}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v10

    if-le v6, v10, :cond_2

    .line 92
    invoke-static {v9}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v6

    invoke-static {v9}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v9

    move-object/from16 v10, p1

    invoke-direct {v1, v10, v6, v9}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->matrixScale(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_0

    :cond_2
    move-object/from16 v10, p1

    move-object v6, v10

    .line 94
    :goto_0
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 95
    sget-object v10, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v11, 0x64

    invoke-virtual {v6, v10, v11, v9}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    const/high16 v10, 0x3f800000    # 1.0f

    .line 98
    :goto_1
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12

    array-length v12, v12

    const v13, 0x19000

    const/high16 v14, 0x42c80000    # 100.0f

    if-le v12, v13, :cond_4

    const v12, 0x3f7d70a4    # 0.99f

    mul-float v10, v10, v12

    const-wide v12, 0x3f847ae147ae147bL    # 0.01

    move-object v15, v8

    float-to-double v7, v10

    cmpl-double v16, v12, v7

    if-lez v16, :cond_3

    const v10, 0x3c23d70a    # 0.01f

    goto :goto_2

    .line 104
    :cond_3
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 105
    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    mul-float v14, v14, v10

    float-to-int v8, v14

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {v6, v7, v8, v9}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-object v8, v15

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    move-object v15, v8

    .line 107
    :goto_2
    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    mul-float v10, v10, v14

    float-to-int v8, v10

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {v6, v7, v8, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 108
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 109
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 110
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v6, 0x1f4

    .line 112
    :try_start_1
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v6, v0

    .line 114
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 116
    :goto_3
    new-instance v0, Ljava/io/File;

    new-array v6, v4, [Ljava/lang/String;

    aput-object v3, v6, v5

    const/4 v7, 0x1

    aput-object v2, v6, v7

    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 118
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v6

    if-nez v6, :cond_5

    new-array v0, v4, [Ljava/lang/String;

    aput-object v3, v0, v5

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 120
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    :cond_5
    move-object v8, v15

    .line 123
    invoke-virtual {v8, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 124
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "avatar_path"

    .line 125
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 126
    invoke-virtual {v1, v0, v2}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->setResult(ILandroid/content/Intent;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 129
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 131
    :cond_6
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0047

    .line 37
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->setContentView(I)V

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->setResult(I)V

    .line 39
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->finish()V

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "avatar_path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->avatarPath:Ljava/lang/String;

    .line 44
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->avatarPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->finish()V

    .line 50
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->avatarPath:Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_2

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->finish()V

    :cond_2
    const v0, 0x7f0900ea

    .line 56
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/edmodo/cropper/CropImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->cropImageView:Lcom/edmodo/cropper/CropImageView;

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->cropImageView:Lcom/edmodo/cropper/CropImageView;

    invoke-virtual {v0, p1}, Lcom/edmodo/cropper/CropImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onSave(Landroid/view/View;)V
    .locals 0

    .line 62
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->cropImageView:Lcom/edmodo/cropper/CropImageView;

    invoke-virtual {p1}, Lcom/edmodo/cropper/CropImageView;->getCroppedImage()Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 67
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;->writeBmp2Storage(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
