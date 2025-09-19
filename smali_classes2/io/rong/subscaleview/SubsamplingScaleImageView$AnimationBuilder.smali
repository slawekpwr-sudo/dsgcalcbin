.class public final Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
.super Ljava/lang/Object;
.source "SubsamplingScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/subscaleview/SubsamplingScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AnimationBuilder"
.end annotation


# instance fields
.field private duration:J

.field private easing:I

.field private interruptible:Z

.field private listener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

.field private origin:I

.field private panLimited:Z

.field private final targetSCenter:Landroid/graphics/PointF;

.field private final targetScale:F

.field final synthetic this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

.field private final vFocus:Landroid/graphics/PointF;


# direct methods
.method private constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;F)V
    .locals 2

    .line 3098
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 3085
    iput-wide v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    const/4 v0, 0x2

    .line 3086
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    const/4 v0, 0x1

    .line 3087
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    .line 3088
    iput-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    .line 3089
    iput-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    .line 3099
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetScale:F

    .line 3100
    invoke-virtual {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 3101
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method private constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;)V
    .locals 2

    .line 3104
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 3085
    iput-wide v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    const/4 p1, 0x2

    .line 3086
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    const/4 p1, 0x1

    .line 3087
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    .line 3088
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    .line 3089
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    .line 3105
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetScale:F

    .line 3106
    iput-object p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 3107
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method private constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 2

    .line 3110
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 3085
    iput-wide v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    const/4 p1, 0x2

    .line 3086
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    const/4 p1, 0x1

    .line 3087
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    .line 3088
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    .line 3089
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    .line 3111
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetScale:F

    .line 3112
    iput-object p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    .line 3113
    iput-object p4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V
    .locals 0

    .line 3080
    invoke-direct {p0, p1, p2, p3, p4}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V
    .locals 0

    .line 3080
    invoke-direct {p0, p1, p2, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;)V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLio/rong/subscaleview/SubsamplingScaleImageView$1;)V
    .locals 0

    .line 3080
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;F)V

    return-void
.end method

.method private constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)V
    .locals 2

    .line 3092
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 3085
    iput-wide v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    const/4 v0, 0x2

    .line 3086
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    const/4 v0, 0x1

    .line 3087
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    .line 3088
    iput-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    .line 3089
    iput-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    .line 3093
    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$1000(Lio/rong/subscaleview/SubsamplingScaleImageView;)F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetScale:F

    .line 3094
    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 3095
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V
    .locals 0

    .line 3080
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)V

    return-void
.end method

.method static synthetic access$1200(Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3080
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withPanLimited(Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3080
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withOrigin(I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object p0

    return-object p0
.end method

.method private withOrigin(I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3178
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    return-object p0
.end method

.method private withPanLimited(Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3170
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    return-object p0
.end method


# virtual methods
.method public start()V
    .locals 9

    .line 3186
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3188
    :try_start_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;->onInterruptedByNewAnim()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3190
    invoke-static {}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$5400()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Error thrown by animation listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3194
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 3195
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 3196
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    iget v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetScale:F

    invoke-static {v2, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6500(Lio/rong/subscaleview/SubsamplingScaleImageView;F)F

    move-result v2

    .line 3197
    iget-boolean v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->panLimited:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    invoke-static {v3, v4, v5, v2, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6600(Lio/rong/subscaleview/SubsamplingScaleImageView;FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v3

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    .line 3198
    :goto_1
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    new-instance v5, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    invoke-static {v4, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6402(Lio/rong/subscaleview/SubsamplingScaleImageView;Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 3199
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$1000(Lio/rong/subscaleview/SubsamplingScaleImageView;)F

    move-result v5

    invoke-static {v4, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3502(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;F)F

    .line 3200
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3602(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;F)F

    .line 3201
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v4, v7, v8}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3202(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;J)J

    .line 3202
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4502(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3203
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v5

    invoke-static {v4, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4402(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3204
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3802(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3205
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v5, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v3

    invoke-static {v4, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3102(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3206
    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v3

    new-instance v4, Landroid/graphics/PointF;

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-direct {v4, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v3, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3702(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3210
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    iget-wide v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    invoke-static {v0, v3, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3302(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;J)J

    .line 3211
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    invoke-static {v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2702(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Z)Z

    .line 3212
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    invoke-static {v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3402(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;I)I

    .line 3213
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->origin:I

    invoke-static {v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3902(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;I)I

    .line 3214
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3202(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;J)J

    .line 3215
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v0

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->listener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    invoke-static {v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2802(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    .line 3217
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    if-eqz v0, :cond_2

    .line 3219
    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v1

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    .line 3220
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v3

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float v3, v3, v2

    sub-float/2addr v1, v3

    .line 3221
    new-instance v3, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-direct {v3, v2, v4, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    .line 3223
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    const/4 v4, 0x1

    invoke-static {v2, v4, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6800(Lio/rong/subscaleview/SubsamplingScaleImageView;ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V

    .line 3225
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    move-result-object v2

    new-instance v4, Landroid/graphics/PointF;

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    .line 3226
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/PointF;->x:F

    sub-float/2addr v6, v0

    add-float/2addr v5, v6

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 3227
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v1

    add-float/2addr v0, v3

    invoke-direct {v4, v5, v0}, Landroid/graphics/PointF;-><init>(FF)V

    .line 3225
    invoke-static {v2, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3702(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3231
    :cond_2
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return-void
.end method

.method public withDuration(J)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3123
    iput-wide p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->duration:J

    return-object p0
.end method

.method public withEasing(I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 3

    .line 3145
    invoke-static {}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$6300()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3148
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->easing:I

    return-object p0

    .line 3146
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown easing type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public withInterruptible(Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3134
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->interruptible:Z

    return-object p0
.end method

.method public withOnAnimationEventListener(Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 0

    .line 3159
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->listener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    return-object p0
.end method
