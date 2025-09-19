.class final enum Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;
.super Ljava/lang/Enum;
.source "CustomServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/cs/CustomServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "EvaluateType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

.field public static final enum EVALUATE_HUMAN:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

.field public static final enum EVALUATE_ROBOT:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 846
    new-instance v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    const/4 v1, 0x0

    const-string v2, "EVALUATE_ROBOT"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_ROBOT:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    .line 847
    new-instance v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    const/4 v2, 0x1

    const-string v3, "EVALUATE_HUMAN"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_HUMAN:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    .line 845
    sget-object v3, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_ROBOT:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_HUMAN:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->$VALUES:[Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 851
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 852
    iput p3, p0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;
    .locals 1

    .line 845
    const-class v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;
    .locals 1

    .line 845
    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->$VALUES:[Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    invoke-virtual {v0}, [Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 856
    iget v0, p0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->value:I

    return v0
.end method
