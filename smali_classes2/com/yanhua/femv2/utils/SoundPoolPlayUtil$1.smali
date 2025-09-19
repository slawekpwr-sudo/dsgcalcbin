.class Lcom/yanhua/femv2/utils/SoundPoolPlayUtil$1;
.super Ljava/lang/Object;
.source "SoundPoolPlayUtil.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->playSound(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .locals 7

    .line 48
    invoke-static {}, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->access$100()Landroid/media/SoundPool;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->access$000()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    return-void
.end method
