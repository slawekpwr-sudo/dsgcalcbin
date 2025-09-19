.class final enum Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
.super Ljava/lang/Enum;
.source "FilePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/activity/FilePreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "SupportResumeStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

.field public static final enum NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

.field public static final enum NOT_SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

.field public static final enum SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 626
    new-instance v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v1, 0x0

    const-string v2, "NOT_SET"

    const/4 v3, -0x1

    invoke-direct {v0, v2, v1, v3}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 627
    new-instance v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v2, 0x1

    const-string v3, "NOT_SUPPORT"

    invoke-direct {v0, v3, v2, v1}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 628
    new-instance v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v3, 0x2

    const-string v4, "SUPPORT"

    invoke-direct {v0, v4, v3, v2}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v0, 0x3

    new-array v0, v0, [Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 625
    sget-object v4, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    aput-object v4, v0, v1

    sget-object v1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    aput-object v1, v0, v3

    sput-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->$VALUES:[Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 632
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 633
    iput p3, p0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->value:I

    return-void
.end method

.method public static valueOf(I)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
    .locals 5

    .line 641
    invoke-static {}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->values()[Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 642
    invoke-virtual {v3}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 646
    :cond_1
    sget-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 647
    iput p0, v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->value:I

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
    .locals 1

    .line 625
    const-class v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
    .locals 1

    .line 625
    sget-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->$VALUES:[Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    invoke-virtual {v0}, [Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 637
    iget v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->value:I

    return v0
.end method
