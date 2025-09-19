.class final Lorg/apache/tools/ant/util/ResourceUtils$1;
.super Ljava/lang/Object;
.source "ResourceUtils.java"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# instance fields
.field private final synthetic val$granularity:J

.field private final synthetic val$sr:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/types/Resource;J)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ResourceUtils$1;->val$sr:Lorg/apache/tools/ant/types/Resource;

    iput-wide p2, p0, Lorg/apache/tools/ant/util/ResourceUtils$1;->val$granularity:J

    return-void
.end method


# virtual methods
.method public isSelected(Lorg/apache/tools/ant/types/Resource;)Z
    .locals 3

    .line 174
    iget-object v0, p0, Lorg/apache/tools/ant/util/ResourceUtils$1;->val$sr:Lorg/apache/tools/ant/types/Resource;

    iget-wide v1, p0, Lorg/apache/tools/ant/util/ResourceUtils$1;->val$granularity:J

    invoke-static {v0, p1, v1, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z

    move-result p1

    return p1
.end method
